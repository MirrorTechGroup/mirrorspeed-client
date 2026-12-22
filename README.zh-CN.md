# MirrorSpeed VPN 客户端

[English](README.md) | **简体中文** | [Русский](README.ru.md) | [Español](README.es.md) | [Français](README.fr.md) | [فارسی](README.fa.md)

**MirrorSpeed VPN（镜速加速器）** 官方开源客户端——支持 Android、Windows、iOS、macOS 及 HarmonyOS 的 VPN/网络加速应用。

- 官网：https://www.mirrorspeed.com
- 安装包发布：https://github.com/MirrorTechGroup/mirrorspeed-releases
- Google Play：https://play.google.com/store/apps/details?id=com.mirrorspeed.vpn

## 这是什么

一个连接 MirrorSpeed VPN 网络的 Flutter 应用，内置两套隧道引擎：

- **优质节点**——基于 sing-box 内核的加固分支，承载 Hysteria2（UDP/QUIC，salamander 混淆）与 VLESS+Reality（TCP/443）协议，支持端口跳跃。早期版本使用 AmneziaWG 衍生内核，网络侧仍保留向后兼容。
- **共享/免费节点**——通过 sing-box 接入社区节点列表，支持分应用路由、中国直连分流规则与防 IPv6 泄漏的隧道配置。

功能特性：一键连接、分应用代理、自动选点、端口跳跃、多语言界面（English、中文、Русский、Español、Français、فارسی），以及永久免费套餐（每日时长额度）。

## 仓库结构

| 路径 | 内容 |
|---|---|
| `lib/` | Dart 应用代码——providers、界面、隧道配置、各类服务 |
| `packages/singbox_flutter/` | 封装 sing-box 内核的 Flutter 插件 |
| `android/` | Android 宿主应用（VpnService） |
| `windows/` | Windows 宿主应用（桌面运行器） |
| `ios/`、`macos/`、`ios_macos_native/` | Apple 宿主应用 + NetworkExtension 隧道 Provider |
| `assets/` | 国旗、图标、分流资源 |
| `tool/` | 开发小工具（图标生成、CN CIDR 列表生成） |
| `release-notes/` | 各版本面向用户的更新日志 |

## 构建

详见 [SETUP.md](SETUP.md)。简要：

```bash
flutter pub get
flutter run \
  --dart-define=SUPABASE_URL=https://your-project.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=your-anon-key \
  --dart-define=API_BASE=https://www.mirrorspeed.com
```

MirrorSpeed 生产环境的 Supabase anon key 收录在 `Makefile` 中以便复现构建。Anon key 在设计上即公开——它随每个发布的安装包分发，并受后端行级安全（RLS）约束，**并非** service key。

### Android 签名

Release 构建需要自备签名密钥库：

```
android/key.properties          # storeFile / storePassword / keyAlias / keyPassword
android/app/mirrorspeed-release.jks
```

两者均已被 gitignore。切勿提交签名密钥。

## 许可证

GNU GPLv3——见 [LICENSE](LICENSE)。基于本代码的衍生作品必须以同样方式开源。

## 安全与隐私

VPN 后端不记录浏览历史、访问目标、DNS 查询或连接 IP。隐私政策见 https://www.mirrorspeed.com/privacy，安全概述见 https://www.mirrorspeed.com/security。

报告安全漏洞请通过 https://www.mirrorspeed.com/support 提交，勿开公开 issue。

## 参与贡献

欢迎 issue 与 pull request。提交即表示同意你的改动以 GPLv3 授权。
