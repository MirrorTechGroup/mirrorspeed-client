# MirrorSpeed VPN — 开源镜像同步脚本
#
# 把 monorepo 的 client/ 导出为公开仓库 mirrorspeed-client 的新 commit。
# 公开仓库 = git archive 导出 + opensource-overlay/ 覆盖层 - 排除清单。
#
# 用法：
#   .\sync-opensource.ps1              # 正常同步
#   .\sync-opensource.ps1 -DryRun      # 只导出比对，不推送
#
# 由 release.ps1 在每次发包后自动调用；也可随时手动跑（例如改了开源相关文件）。

param(
    [string]$Version = '',
    [switch]$DryRun
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$PUBLIC_REPO = 'MirrorTechGroup/mirrorspeed-client'
$PUBLIC_URL  = "https://github.com/$PUBLIC_REPO.git"

# 排除清单（相对 client/ 的路径）：内部文档、内部发布自动化、内部 README、覆盖层自身
$EXCLUDE = @('docs', 'release.ps1', 'README.md', 'opensource-overlay')

function Step($msg) { Write-Host "==> $msg" -ForegroundColor Cyan }

# --- 定位 monorepo 根 ---------------------------------------------------------
$CLIENT_DIR = $PSScriptRoot
$REPO_ROOT  = Split-Path $CLIENT_DIR -Parent
Push-Location $REPO_ROOT
try {
    $HEAD      = (git rev-parse HEAD).Trim()
    $HEADSHORT = (git rev-parse --short HEAD).Trim()
    if (-not $Version) {
        $pubspec = Get-Content "$CLIENT_DIR\pubspec.yaml" -Raw
        if ($pubspec -match 'version:\s*([0-9]+\.[0-9]+\.[0-9]+)') { $Version = $Matches[1] }
    }
    Step "monorepo HEAD = $HEADSHORT, version = $Version"

    $dirty = git status --porcelain -- client/
    if ($dirty) {
        Write-Host "WARNING: client/ 有未提交改动——导出的是已提交的 HEAD，未提交内容不会进公开仓库" -ForegroundColor Yellow
    }

    # --- 导出 HEAD 的 client/ ---------------------------------------------------
    $WORK = Join-Path $env:TEMP ("ms-opensource-sync-" + [guid]::NewGuid().ToString('N').Substring(0, 8))
    $EXPORT = Join-Path $WORK 'export'
    $PUBDIR = Join-Path $WORK 'public'
    New-Item -ItemType Directory -Path $EXPORT -Force | Out-Null

    Step "导出 client/ (HEAD，经本地浅克隆，避开 tar 兼容性问题)"
    $MONO = Join-Path $WORK 'mono'
    git clone --quiet --depth 1 --no-hardlinks -c core.eol=lf -c core.autocrlf=false ("file:///" + $REPO_ROOT.Replace([char]92, "/")) $MONO
    $SRC = Join-Path $MONO 'client'
    if (-not (Test-Path $SRC)) { throw "export failed: $SRC missing" }
    # 浅克隆是 HEAD 快照——直接拿 working tree，扔掉它的 .git
    Remove-Item -Recurse -Force (Join-Path $MONO '.git') -ErrorAction SilentlyContinue

    # --- 应用排除清单 -----------------------------------------------------------
    foreach ($ex in $EXCLUDE) {
        $p = Join-Path $SRC $ex
        if (Test-Path $p) { Remove-Item -Recurse -Force $p }
    }

    # --- 应用 overlay（公开仓库特有的 README/LICENSE/.gitignore）-----------------
    $OVERLAY = Join-Path $CLIENT_DIR 'opensource-overlay'
    if (-not (Test-Path "$OVERLAY\README.md")) { throw "overlay missing: $OVERLAY" }
    Copy-Item -Recurse -Force "$OVERLAY\*" $SRC
    Copy-Item -Force "$OVERLAY\.gitignore" $SRC -ErrorAction SilentlyContinue

    if ($DryRun) {
        Step "DryRun：导出结果在 $SRC（未推送）"
        return
    }

    # --- 克隆公开仓库，替换内容（保留 .git），增量提交 ---------------------------
    Step "克隆 $PUBLIC_REPO"
    git -c core.autocrlf=false clone --quiet $PUBLIC_URL $PUBDIR
    Get-ChildItem -Force $PUBDIR | Where-Object { $_.Name -ne '.git' } | Remove-Item -Recurse -Force
    Copy-Item -Recurse -Force "$SRC\*" $PUBDIR
    # 隐藏文件（.gitignore）不在 * 通配符里，单独拷
    Get-ChildItem -Force $SRC | Where-Object { $_.Name -like '.*' -and $_.Name -ne '.git' } |
        ForEach-Object { Copy-Item -Recurse -Force $_.FullName $PUBDIR }

    Push-Location $PUBDIR
    try {
        git -c core.autocrlf=false add -A
        $diff = git diff --cached --stat
        if (-not $diff) {
            Step "公开仓库已是最新，无变化"
            return
        }
        Write-Host $diff
        $msg = "Sync with mirrorspeed monorepo @ $HEADSHORT"
        if ($Version) { $msg = "v$Version — sync with mirrorspeed monorepo @ $HEADSHORT" }
        git -c user.name='MirrorTechGroup' -c user.email='mirrorspeed@mirrorquant.com' commit -qm $msg
        git push -q origin HEAD
        Step "已推送：$msg"
        Write-Host "  https://github.com/$PUBLIC_REPO" -ForegroundColor Green
    } finally { Pop-Location }
} finally { Pop-Location }
