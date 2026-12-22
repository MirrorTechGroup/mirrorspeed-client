# MirrorSpeed VPN Client

**English** | [简体中文](README.zh-CN.md) | [Русский](README.ru.md) | [Español](README.es.md) | [Français](README.fr.md) | [فارسی](README.fa.md)

The official open-source client for **MirrorSpeed VPN** — a VPN and network accelerator for Android, Windows, iOS, macOS and HarmonyOS.

- Website: https://www.mirrorspeed.com
- Releases (binaries): https://github.com/MirrorTechGroup/mirrorspeed-releases
- Google Play: https://play.google.com/store/apps/details?id=com.mirrorspeed.vpn

## What this is

A Flutter application that connects to MirrorSpeed's VPN network. It ships with two tunnel engines:

- **Premium nodes** — a hardened fork of the sing-box core speaking Hysteria2 (UDP/QUIC with salamander obfuscation) and VLESS+Reality over TCP/443, with port hopping. Legacy versions of the app used an AmneziaWG-derived kernel, which the network still supports for backward compatibility.
- **Shared/free nodes** — community node lists handled through sing-box with per-app routing, China-direct routing rules and anti-IPv6-leak tunnel configuration.

Features include one-tap connect, per-app split tunneling, automatic node selection, port hopping, multi-language UI (English, 中文, Русский, Español, Français, فارسی), and a free-forever plan with a daily time allowance.

## Repository layout

| Path | What |
|---|---|
| `lib/` | Dart application code — providers, screens, tunnel configuration, services |
| `packages/singbox_flutter/` | Flutter plugin wrapping the sing-box core |
| `android/` | Android host app (VpnService) |
| `windows/` | Windows host app (desktop runner) |
| `ios/`, `macos/`, `ios_macos_native/` | Apple host apps + NetworkExtension tunnel provider |
| `assets/` | Flags, icons, routing assets |
| `tool/` | Small dev utilities (icon generation, CN CIDR list generation) |
| `release-notes/` | Per-version user-facing changelogs |

## Building

See [SETUP.md](SETUP.md). In short:

```bash
flutter pub get
flutter run \
  --dart-define=SUPABASE_URL=https://your-project.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=your-anon-key \
  --dart-define=API_BASE=https://www.mirrorspeed.com
```

MirrorSpeed's production Supabase anon key is included in the `Makefile` for reproducible builds. Anon keys are public-by-design — they ship inside every released binary and are constrained by row-level security on the backend. They are **not** service keys.

### Android signing

Release builds require a keystore you must supply yourself:

```
android/key.properties          # storeFile / storePassword / keyAlias / keyPassword
android/app/mirrorspeed-release.jks
```

Both are gitignored. Never commit signing keys.

## License

GNU GPLv3 — see [LICENSE](LICENSE). If you build on this code, your derivative work must also be open source.

## Security & privacy

The VPN backend keeps no browsing history, traffic destinations, DNS queries or connection IPs. See the privacy policy at https://www.mirrorspeed.com/privacy and the security overview at https://www.mirrorspeed.com/security.

To report a vulnerability, use https://www.mirrorspeed.com/support instead of opening a public issue.

## Contributing

Issues and pull requests are welcome. By contributing you agree your changes are licensed under GPLv3.
