<div dir="rtl">

# کلاینت MirrorSpeed VPN

<div dir="ltr">

[English](README.md) | [简体中文](README.zh-CN.md) | [Русский](README.ru.md) | [Español](README.es.md) | [Français](README.fr.md) | **فارسی**

</div>

کلاینت رسمی متن‌باز **MirrorSpeed VPN** — یک VPN و شتاب‌دهنده شبکه برای Android، Windows، iOS، macOS و HarmonyOS.

- وب‌سایت: https://www.mirrorspeed.com
- نسخه‌های منتشرشده (فایل‌های اجرایی): https://github.com/MirrorTechGroup/mirrorspeed-releases
- Google Play: https://play.google.com/store/apps/details?id=com.mirrorspeed.vpn

## این چیست

یک اپلیکیشن Flutter که به شبکهٔ VPN میروراسپید متصل می‌شود و دو موتور تونل دارد:

- **نودهای پرمیوم** — فورک سخت‌گیرانهٔ هستهٔ sing-box با پروتکل‌های Hysteria2 ‏(UDP/QUIC با مبه‌م‌سازی salamander) و VLESS+Reality روی TCP/443، همراه با port hopping. نسخه‌های قدیمی اپ از هستهٔ مشتق‌شده از AmneziaWG استفاده می‌کردند که شبکه همچنان برای سازگاری پشتیبانی می‌کند.
- **نودهای اشتراکی/رایگان** — فهرست‌های نود اجتماعی از طریق sing-box: مسیریابی per-app، قوانین اتصال مستقیم برای چین و پیکربندی ضدنشتی IPv6.

امکانات: اتصال با یک لمس، split tunneling به‌ازای هر اپلیکیشن، انتخاب خودکار نود، port hopping، رابط چندزبانه (English، 中文، Русский، Español، Français، فارسی) و طرح رایگان دائمی با سهمیهٔ زمانی روزانه.

## ساختار مخزن

| مسیر | محتوا |
|---|---|
| `lib/` | کد Dart اپلیکیشن — providerها، صفحه‌ها، پیکربندی تونل، سرویس‌ها |
| `packages/singbox_flutter/` | افزونهٔ Flutter که هستهٔ sing-box را می‌پوشاند |
| `android/` | اپ میزبان اندروید (VpnService) |
| `windows/` | اپ میزبان ویندوز (اجراکنندهٔ دسکتاپ) |
| `ios/`، `macos/`، `ios_macos_native/` | اپ‌های میزبان اپل + ارائه‌دهندهٔ تونل NetworkExtension |
| `assets/` | پرچم‌ها، آیکون‌ها، منابع مسیریابی |
| `tool/` | ابزارهای توسعه (تولید آیکون، فهرست CN CIDR) |
| `release-notes/` | تغییرات هر نسخه برای کاربران |

## ساخت

به [SETUP.md](SETUP.md) مراجعه کنید. به‌طور خلاصه:

<div dir="ltr">

```bash
flutter pub get
flutter run \
  --dart-define=SUPABASE_URL=https://your-project.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=your-anon-key \
  --dart-define=API_BASE=https://www.mirrorspeed.com
```

</div>

کلید anon محیط production در `Makefile` برای ساخت‌های تکرارپذیر گنجانده شده است. کلیدهای anon ذاتاً عمومی‌اند — در هر فایل اجرایی منتشرشده وجود دارند و در بک‌اند با row-level security محدود می‌شوند. این‌ها service key **نیستند**.

### امضای اندروید

بیلدهای release به keystore نیاز دارند که باید خودتان تهیه کنید:

<div dir="ltr">

```
android/key.properties          # storeFile / storePassword / keyAlias / keyPassword
android/app/mirrorspeed-release.jks
```

</div>

هر دو در gitignore هستند. هرگز کلیدهای امضا را commit نکنید.

## مجوز

GNU GPLv3 — به [LICENSE](LICENSE) مراجعه کنید. اگر روی این کد بسازید، اثر مشتق‌شده نیز باید متن‌باز باشد.

## امنیت و حریم خصوصی

بک‌اند VPN هیچ تاریخچهٔ مرور، مقصد ترافیک، کوئری DNS یا IP اتصال را نگه نمی‌دارد. سیاست حریم خصوصی: https://www.mirrorspeed.com/privacy و نمای کلی امنیت: https://www.mirrorspeed.com/security.

برای گزارش آسیب‌پذیری از https://www.mirrorspeed.com/support استفاده کنید و issue عمومی باز نکنید.

## مشارکت

Issueها و pull requestها خوش‌آمدند. با مشارکت، می‌پذیرید که تغییراتتان تحت GPLv3 منتشر شود.

</div>
