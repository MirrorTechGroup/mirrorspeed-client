# MirrorSpeed VPN — клиент

[English](README.md) | [简体中文](README.zh-CN.md) | **Русский** | [Español](README.es.md) | [Français](README.fr.md) | [فارسی](README.fa.md)

Официальный открытый клиент **MirrorSpeed VPN** — VPN и сетевого ускорителя для Android, Windows, iOS, macOS и HarmonyOS.

- Сайт: https://www.mirrorspeed.com
- Релизы (бинарники): https://github.com/MirrorTechGroup/mirrorspeed-releases
- Google Play: https://play.google.com/store/apps/details?id=com.mirrorspeed.vpn

## Что это

Flutter-приложение для подключения к сети MirrorSpeed VPN. Включает два туннельных движка:

- **Премиум-узлы** — усиленный форк ядра sing-box с протоколами Hysteria2 (UDP/QUIC, обфускация salamander) и VLESS+Reality поверх TCP/443, с перескоком портов. Ранние версии приложения использовали ядро на базе AmneziaWG — сеть сохраняет обратную совместимость.
- **Общие/бесплатные узлы** — списки публичных узлов через sing-box: поаппаратная маршрутизация, правила прямого подключения для Китая и защита от утечек IPv6.

Возможности: подключение в один тап, split tunneling по приложениям, автовыбор узла, перескок портов, мультиязычный интерфейс (English, 中文, Русский, Español, Français, فارسی) и бессрочный бесплатный тариф с дневным лимитом времени.

## Структура репозитория

| Путь | Содержимое |
|---|---|
| `lib/` | Код приложения на Dart — провайдеры, экраны, конфигурация туннеля, сервисы |
| `packages/singbox_flutter/` | Flutter-плагин-обёртка над ядром sing-box |
| `android/` | Android-хост (VpnService) |
| `windows/` | Windows-хост (десктопный раннер) |
| `ios/`, `macos/`, `ios_macos_native/` | Apple-хосты + NetworkExtension-провайдер туннеля |
| `assets/` | Флаги, иконки, ресурсы маршрутизации |
| `tool/` | Утилиты разработки (генерация иконок, списка CN CIDR) |
| `release-notes/` | Пользовательские changelog по версиям |

## Сборка

См. [SETUP.md](SETUP.md). Кратко:

```bash
flutter pub get
flutter run \
  --dart-define=SUPABASE_URL=https://your-project.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=your-anon-key \
  --dart-define=API_BASE=https://www.mirrorspeed.com
```

Продакшен anon key Supabase включён в `Makefile` для воспроизводимых сборок. Anon key публичен by design — он поставляется в каждом бинарнике и ограничен row-level security на бэкенде. Это **не** service key.

### Подпись Android

Release-сборке нужен keystore, который вы предоставляете сами:

```
android/key.properties          # storeFile / storePassword / keyAlias / keyPassword
android/app/mirrorspeed-release.jks
```

Оба файла в gitignore. Никогда не коммитьте ключи подписи.

## Лицензия

GNU GPLv3 — см. [LICENSE](LICENSE). Производные работы на базе этого кода обязаны быть открытыми.

## Безопасность и приватность

Бэкенд VPN не хранит историю посещений, адреса трафика, DNS-запросы и IP подключений. Политика приватности: https://www.mirrorspeed.com/privacy, обзор безопасности: https://www.mirrorspeed.com/security.

Об уязвимостях сообщайте через https://www.mirrorspeed.com/support, а не в публичные issue.

## Участие в разработке

Issues и pull request приветствуются. Отправляя изменения, вы соглашаетесь на их лицензирование под GPLv3.
