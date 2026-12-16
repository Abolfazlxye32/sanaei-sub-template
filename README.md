<div align="center">

# ✨ تمپلیت اشتراک سنایی WantedX

### Sanaei (3x-ui) Subscription Template

**صفحه اشتراک حرفه‌ای، فارسی و اپ‌مانند برای پنل سنایی (3x-ui)**
<br>
**A polished, app-like subscription page for the Sanaei (3x-ui) panel**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![3x-ui](https://img.shields.io/badge/3x--ui-compatible-blue.svg)](https://github.com/MHSanaei/3x-ui)
[![Persian / English](https://img.shields.io/badge/FA%20%7C%20EN-bilingual-green.svg)](#)
[![One-line install](https://img.shields.io/badge/install-one--line-purple.svg)](#-نصب-تک‌خطی--one-line-install)

[🇮🇷 فارسی](#-فارسی) · [🇬🇧 English](#-english)

</div>

---

## 📸 پیش‌نمایش | Screenshots

> عکس‌های پیش‌نمایش را اینجا اضافه کنید؛ مثلاً `docs/home.png`، `docs/subscription.png` و `docs/settings.png`.
>
> Add your screenshots here, e.g. `docs/home.png`, `docs/subscription.png`, and `docs/settings.png`.

<!-- ![Home](docs/home.png) -->

---

## 🇮🇷 فارسی

تمپلیت **WantedX** صفحه ساده و پیش‌فرض اشتراک سنایی را به یک تجربه شبیه اپ تبدیل می‌کند؛ با فونت وزیرمتن، کارت‌های شیشه‌ای، منوی پایین شناور، نمودار مصرف، دکمه اتصال و وضعیت زنده کاربر.

همه اطلاعات از خود پنل می‌آیند؛ حجم، انقضا، کانفیگ‌ها و وضعیت آنلاین ظاهری نیستند و با متغیرهای رسمی قالب اشتراک 3x-ui خوانده می‌شوند.

### ✨ ویژگی‌ها

- 📊 **حجم واقعی از پنل** — مصرف، باقی‌مانده، کل، دانلود/آپلود، دونات مصرف و نوار پیشرفت
- 🟢 **وضعیت درست کاربر**
  - آنلاین → **«کاربر آنلاین است»**
  - آفلاینِ فعال → **«آماده برای اتصال»**
  - غیرفعال / منقضی / حجم تمام‌شده → دکمه اتصال خاموش و برچسب وضعیت خودش
- ⚡ **افزودن با یک کلیک**
  - **Happ** با `happ://add/`
  - **v2rayNG** با `v2rayng://install-config?url=`
  - دکمه جایگزین **کپی لینک و Import از کلیپ‌بورد**
- 🔗 **کپی و QR** — لینک اشتراک، JSON و Clash، QR با ذخیره عکس
- 🧩 **لیست کانفیگ‌ها** — جستجو، بج پروتکل، نام واقعی کانفیگ و کپی تکی
- 📣 **اطلاعیه و پشتیبانی** — از تنظیمات خود پنل خوانده می‌شوند
- 🌗 **تم و زبان** — روشن/تیره، ۵ رنگ اصلی، فارسی/English با ذخیره انتخاب کاربر
- 🔄 **آپدیت زنده** — هر ۱۰ ثانیه با `?format=info`، بدون رفرش صفحه
- 📅 **انقضا و آخرین آنلاین** — تاریخ شمسی، روزهای مانده و وضعیت فعال/آنلاین
- ♿ **دسترس‌پذیر و روان** — آیکون SVG، انیمیشن ملایم و احترام به `prefers-reduced-motion`

### 🚀 نصب تک‌خطی

روی سرور پنل سنایی اجرا کنید:

```bash
curl -fsSL https://raw.githubusercontent.com/Abolfazlxye32/wantedx-sub-template/main/install.sh | sudo bash
```

اسکریپت پوشه `/etc/3x-ui/sub_templates/wantedx` را می‌سازد و `index.html` را آنجا نصب می‌کند.

### 🚀 نصب تک‌خطی پاسارگاد | PasarGuard one-line install

روی سرور پنل پاسارگاد اجرا کنید:

```bash
curl -fsSL https://raw.githubusercontent.com/Abolfazlxye32/wantedx-sub-template/main/install-pasarguard.sh | sudo bash
pasarguard restart
```

اسکریپت تمپلیت را در `/var/lib/pasarguard/templates/subscription/index.html` نصب می‌کند و اگر لازم باشد این دو خط را به `/opt/pasarguard/.env` اضافه می‌کند:

```env
CUSTOM_TEMPLATES_DIRECTORY="/var/lib/pasarguard/templates/"
SUBSCRIPTION_PAGE_TEMPLATE="subscription/index.html"
```

نسخه پاسارگاد از متغیرهای Jinja2 خود پنل (`user.username`، `user.status`، `user.used_traffic`، `user.data_limit`، `user.expire`، `user.online_at`، `links`) استفاده می‌کند؛ اطلاعیه و پشتیبانی از هدرهای `announce` و `support-url` خوانده می‌شوند.

### ⚙️ قدم بعدی در پنل

1. در پنل بروید: **Settings → Subscription → Information**
2. مقدار **Sub Theme Directory** را روی مسیر زیر بگذارید و ذخیره کنید:

```text
/etc/3x-ui/sub_templates/wantedx
```

3. لینک اشتراک یک کاربر واقعی را باز کنید و حجم، وضعیت و دکمه **v2rayNG** را تست کنید.

> برای برگشت به صفحه پیش‌فرض، **Sub Theme Directory** را خالی کنید.

### 🛠 نصب دستی

```bash
sudo mkdir -p /etc/3x-ui/sub_templates/wantedx
sudo cp index.html /etc/3x-ui/sub_templates/wantedx/index.html
```

سپس قدم بعدی در پنل را انجام دهید.

### 📣 اطلاعیه و پشتیبانی

- **اخبار / اطلاعیه:** در پنل بروید **Settings → Subscription → Announce** و متن را بنویسید؛ در صفحه اعلان‌های تمپلیت نمایش داده می‌شود.
- **لینک پشتیبانی:** از **Settings → Subscription → Information** مقدار Support URL را تنظیم کنید.
- **عنوان اشتراک:** از همان بخش، Subscription Title برای برند و عنوان صفحه استفاده می‌شود.

### 🎨 شخصی‌سازی

- عنوان و لینک پشتیبانی را از تنظیمات پنل عوض کنید؛ نیازی به ویرایش فایل نیست.
- کاربر می‌تواند تم روشن/تیره، رنگ اصلی و زبان فارسی/English را خودش انتخاب کند و انتخابش روی گوشی ذخیره می‌شود.
- برای تغییر رنگ پیش‌فرض، فونت یا متن‌ها، فایل `index.html` را ویرایش و دوباره روی سرور کپی کنید.

### ❓ سؤال‌های پرتکرار

**حجم و وضعیت واقعاً از پنل می‌آید؟**
بله. مصرف از بایت‌های واقعی پنل، باقی‌مانده و کل از متغیرهای رسمی، انقضا از زمان پنل و آنلاین بودن از وضعیت زنده کاربر خوانده می‌شود.

**چرا کاربر غیرفعال «آماده اتصال» نمی‌بیند؟**
چون غیرفعال، منقضی یا حجم‌تمام‌شده جدا تشخیص داده می‌شود و دکمه اتصال خاموش می‌ماند.

**اگر دکمه v2rayNG اپ را باز نکرد چه؟**
از دکمه **کپی لینک و Import از کلیپ‌بورد** استفاده کنید؛ لینک را کپی کنید و داخل v2rayNG از کلیپ‌بورد وارد کنید.

**فونت و QR از کجا می‌آیند؟**
فونت متغیر وزیرمتن و کتابخانه QR از CDN ‏(jsDelivr) بارگذاری می‌شوند؛ اگر CDN در دسترس نباشد، بقیه صفحه همچنان کار می‌کند.

**چطور به تمپلیت پیش‌فرض برگردم؟**
در پنل، **Sub Theme Directory** را خالی و ذخیره کنید.

---

## 🇬🇧 English

**WantedX** turns the default Sanaei subscription page into a polished, app-like experience: Vazirmatn typography, glass cards, a floating bottom navigation, a usage donut, a prominent connect button, and live user status.

Everything comes from the panel itself. Usage, expiry, configs, and online status are not decorative; they are rendered from the official 3x-ui subscription template variables.

### ✨ Features

- 📊 **Real usage from the panel** — used, remaining, total, download/upload, usage donut, and progress bar
- 🟢 **Correct user status**
  - Online → **“User is online”**
  - Active and offline → **“Ready to connect”**
  - Inactive / expired / volume exhausted → connect button disabled with its own status label
- ⚡ **One-tap add**
  - **Happ** via `happ://add/`
  - **v2rayNG** via `v2rayng://install-config?url=`
  - **Copy link & import from clipboard** fallback
- 🔗 **Copy & QR** — subscription link, JSON, Clash, and a downloadable QR code
- 🧩 **Config list** — search, protocol badges, real config names, and per-config copy
- 📣 **Announcement & support** — read from the panel settings
- 🌗 **Theme & language** — light/dark, 5 accent colors, Persian/English with saved preference
- 🔄 **Live updates** — every 10 seconds via `?format=info`, without reloading
- 📅 **Expiry & last online** — Jalali date, days left, and active/online state
- ♿ **Accessible & smooth** — SVG icons, gentle motion, and `prefers-reduced-motion` support

### 🚀 One-line install

Run this on your Sanaei panel server:

```bash
curl -fsSL https://raw.githubusercontent.com/Abolfazlxye32/wantedx-sub-template/main/install.sh | sudo bash
```

The script creates `/etc/3x-ui/sub_templates/wantedx` and installs `index.html` there.

### ⚙️ Next step in the panel

1. Go to **Settings → Subscription → Information**
2. Set **Sub Theme Directory** to:

```text
/etc/3x-ui/sub_templates/wantedx
```

3. Save, open a real user's subscription link, and test usage, status, and the **v2rayNG** button.

> To revert to the default page, clear **Sub Theme Directory**.

### 🛠 Manual install

```bash
sudo mkdir -p /etc/3x-ui/sub_templates/wantedx
sudo cp index.html /etc/3x-ui/sub_templates/wantedx/index.html
```

Then complete the panel step above.

### 📣 Announcement & support

- **Announcement:** set it in **Settings → Subscription → Announce**; it appears on the template's notifications page.
- **Support link:** set Support URL in **Settings → Subscription → Information**.
- **Subscription title:** set Subscription Title in the same section for branding.

### 🎨 Customization

- Change the title and support link from panel settings; no file editing needed.
- Users can choose light/dark theme, accent color, and Persian/English; their choice is saved on their device.
- To change the default color, font, or copy, edit `index.html` and copy it to the server again.

### ❓ FAQ

**Is usage/status really from the panel?**
Yes. Usage comes from the panel's real byte counters, remaining/total from official variables, expiry from panel time, and online state from live client tracking.

**Why doesn't an inactive user see “Ready to connect”?**
Inactive, expired, and volume-exhausted states are detected separately and keep the connect button disabled.

**What if the v2rayNG button doesn't open the app?**
Use **Copy link & import from clipboard**, then import from clipboard inside v2rayNG.

**Where do the font and QR library come from?**
The Vazirmatn variable font and QR library load from jsDelivr CDN; if the CDN is unreachable, the rest of the page still works.

**How do I revert to the default template?**
Clear **Sub Theme Directory** in the panel and save.

---

## 🗂 ساختار ریپو | Repository structure

```text
.
├── index.html    # تمپلیت اشتراک | subscription template
├── install.sh    # نصب تک‌خطی سنایی | Sanaei one-line installer
├── install-pasarguard.sh  # نصب تک‌خطی پاسارگاد | PasarGuard one-line installer
├── pasarguard/index.html  # تمپلیت پاسارگاد | PasarGuard template
└── README.md
```

## 🧬 متغیرهای پنل | Panel variables

این تمپلیت از هر ۲۲ متغیر رسمی قالب اشتراک 3x-ui استفاده می‌کند.
This template uses all 22 official 3x-ui subscription template variables:

`.sId` · `.enabled` · `.isOnline` · `.download` · `.upload` · `.total` · `.used` · `.remained` · `.expire` · `.lastOnline` · `.downloadByte` · `.uploadByte` · `.totalByte` · `.subUrl` · `.subJsonUrl` · `.subClashUrl` · `.subTitle` · `.subSupportUrl` · `.links` · `.emails` · `.announce` · `.datepicker`

📚 مستندات رسمی | Official docs:
https://github.com/MHSanaei/3x-ui/blob/main/docs/custom-subscription-templates.md

---

## 📄 License

MIT — آزادانه استفاده، تغییر و منتشر کنید؛ فقط اطلاعیه کپی‌رایت و متن مجوز را نگه دارید.
<br>
MIT — use, modify, and share freely; keep the copyright and license notice.

<div align="center">

**ساخته‌شده با ❤️ برای کاربران سنایی**
<br>
**Made with ❤️ for Sanaei users**

</div>
