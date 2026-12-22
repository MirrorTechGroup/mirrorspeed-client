# Cliente de MirrorSpeed VPN

[English](README.md) | [简体中文](README.zh-CN.md) | [Русский](README.ru.md) | **Español** | [Français](README.fr.md) | [فارسی](README.fa.md)

Cliente oficial de código abierto de **MirrorSpeed VPN** — una VPN y acelerador de red para Android, Windows, iOS, macOS y HarmonyOS.

- Web: https://www.mirrorspeed.com
- Releases (binarios): https://github.com/MirrorTechGroup/mirrorspeed-releases
- Google Play: https://play.google.com/store/apps/details?id=com.mirrorspeed.vpn

## Qué es esto

Una aplicación Flutter que se conecta a la red VPN de MirrorSpeed. Incluye dos motores de túnel:

- **Nodos premium** — un fork endurecido del núcleo sing-box con Hysteria2 (UDP/QUIC con ofuscación salamander) y VLESS+Reality sobre TCP/443, con salto de puertos. Las versiones antiguas usaban un kernel derivado de AmneziaWG, que la red sigue admitiendo por compatibilidad.
- **Nodos compartidos/gratuitos** — listas de nodos comunitarios gestionadas con sing-box: enrutamiento por aplicación, reglas de conexión directa para China y configuración anti-fugas de IPv6.

Funciones: conexión con un toque, split tunneling por app, selección automática de nodo, salto de puertos, interfaz multilingüe (English, 中文, Русский, Español, Français, فارسی) y un plan gratuito permanente con límite diario de tiempo.

## Estructura del repositorio

| Ruta | Contenido |
|---|---|
| `lib/` | Código Dart de la app — providers, pantallas, configuración del túnel, servicios |
| `packages/singbox_flutter/` | Plugin de Flutter que envuelve el núcleo sing-box |
| `android/` | App host de Android (VpnService) |
| `windows/` | App host de Windows (runner de escritorio) |
| `ios/`, `macos/`, `ios_macos_native/` | Apps host de Apple + proveedor de túnel NetworkExtension |
| `assets/` | Banderas, iconos, recursos de enrutamiento |
| `tool/` | Utilidades de desarrollo (generación de iconos, lista CN CIDR) |
| `release-notes/` | Changelogs por versión orientados al usuario |

## Compilación

Ver [SETUP.md](SETUP.md). En resumen:

```bash
flutter pub get
flutter run \
  --dart-define=SUPABASE_URL=https://your-project.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=your-anon-key \
  --dart-define=API_BASE=https://www.mirrorspeed.com
```

La anon key de Supabase de producción está incluida en el `Makefile` para compilaciones reproducibles. Las anon keys son públicas por diseño — se distribuyen en cada binario y están restringidas por row-level security en el backend. **No** son service keys.

### Firma de Android

Las compilaciones release requieren un keystore que debes proporcionar:

```
android/key.properties          # storeFile / storePassword / keyAlias / keyPassword
android/app/mirrorspeed-release.jks
```

Ambos están en gitignore. Nunca subas claves de firma.

## Licencia

GNU GPLv3 — ver [LICENSE](LICENSE). Si compilas sobre este código, tu trabajo derivado también debe ser de código abierto.

## Seguridad y privacidad

El backend VPN no guarda historial de navegación, destinos de tráfico, consultas DNS ni IPs de conexión. Política de privacidad: https://www.mirrorspeed.com/privacy, resumen de seguridad: https://www.mirrorspeed.com/security.

Para reportar una vulnerabilidad, usa https://www.mirrorspeed.com/support en lugar de abrir un issue público.

## Contribuir

Issues y pull requests son bienvenidos. Al contribuir aceptas que tus cambios se licencien bajo GPLv3.
