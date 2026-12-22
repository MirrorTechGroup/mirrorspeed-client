# Client MirrorSpeed VPN

[English](README.md) | [简体中文](README.zh-CN.md) | [Русский](README.ru.md) | [Español](README.es.md) | **Français** | [فارسی](README.fa.md)

Client officiel open source de **MirrorSpeed VPN** — un VPN et accélérateur réseau pour Android, Windows, iOS, macOS et HarmonyOS.

- Site : https://www.mirrorspeed.com
- Releases (binaires) : https://github.com/MirrorTechGroup/mirrorspeed-releases
- Google Play : https://play.google.com/store/apps/details?id=com.mirrorspeed.vpn

## Qu'est-ce que c'est

Une application Flutter qui se connecte au réseau VPN de MirrorSpeed. Elle embarque deux moteurs de tunnel :

- **Nœuds premium** — un fork durci du noyau sing-box parlant Hysteria2 (UDP/QUIC avec obfuscation salamander) et VLESS+Reality sur TCP/443, avec saut de ports. Les anciennes versions utilisaient un noyau dérivé d'AmneziaWG, toujours pris en charge par le réseau pour la compatibilité.
- **Nœuds partagés/gratuits** — listes de nœuds communautaires gérées via sing-box : routage par application, règles de connexion directe pour la Chine et protection anti-fuite IPv6.

Fonctionnalités : connexion en un geste, split tunneling par application, sélection automatique de nœud, saut de ports, interface multilingue (English, 中文, Русский, Español, Français, فارسی) et un forfait gratuit permanent avec quota de temps quotidien.

## Structure du dépôt

| Chemin | Contenu |
|---|---|
| `lib/` | Code Dart de l'app — providers, écrans, configuration du tunnel, services |
| `packages/singbox_flutter/` | Plugin Flutter encapsulant le noyau sing-box |
| `android/` | App hôte Android (VpnService) |
| `windows/` | App hôte Windows (runner bureau) |
| `ios/`, `macos/`, `ios_macos_native/` | Apps hôtes Apple + fournisseur de tunnel NetworkExtension |
| `assets/` | Drapeaux, icônes, ressources de routage |
| `tool/` | Utilitaires de dev (génération d'icônes, liste CN CIDR) |
| `release-notes/` | Changelogs par version orientés utilisateur |

## Compilation

Voir [SETUP.md](SETUP.md). En résumé :

```bash
flutter pub get
flutter run \
  --dart-define=SUPABASE_URL=https://your-project.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=your-anon-key \
  --dart-define=API_BASE=https://www.mirrorspeed.com
```

La anon key Supabase de production est incluse dans le `Makefile` pour des builds reproductibles. Les anon keys sont publiques par conception — elles sont distribuées dans chaque binaire et contraintes par le row-level security côté backend. Ce ne sont **pas** des service keys.

### Signature Android

Les builds release nécessitent un keystore que vous devez fournir :

```
android/key.properties          # storeFile / storePassword / keyAlias / keyPassword
android/app/mirrorspeed-release.jks
```

Les deux sont dans gitignore. Ne commitez jamais de clés de signature.

## Licence

GNU GPLv3 — voir [LICENSE](LICENSE). Toute œuvre dérivée de ce code doit également être open source.

## Sécurité et confidentialité

Le backend VPN ne conserve ni historique de navigation, ni destinations de trafic, ni requêtes DNS, ni IP de connexion. Politique de confidentialité : https://www.mirrorspeed.com/privacy, aperçu sécurité : https://www.mirrorspeed.com/security.

Pour signaler une vulnérabilité, utilisez https://www.mirrorspeed.com/support plutôt que d'ouvrir un issue public.

## Contribuer

Issues et pull requests bienvenus. En contribuant, vous acceptez que vos modifications soient sous licence GPLv3.
