<p align="center"><img src="docs/icon.png" width="128" height="128" alt="HexClipboard icon"></p>

<h1 align="center">HexClipboard</h1>

<p align="center">A fully local <b>clipboard history</b> app for the macOS menu bar. It keeps the text, links and images you copy and brings them back with a single shortcut.</p>

<p align="center"><a href="https://github.com/Huseyinkayaw/HexClipboard/raw/main/release/HexClipboard.dmg"><b>⬇ Download HexClipboard.dmg</b></a> &nbsp;·&nbsp; macOS 14+ &nbsp;·&nbsp; Apple Silicon &nbsp;·&nbsp; Free &amp; open source &nbsp;·&nbsp; <a href="#türkçe">Türkçe</a></p>

![HexClipboard](docs/screenshot.png)

## How to install & open
Requires macOS 14+ on an Apple Silicon Mac (M1 or later).

1. **[⬇ Download HexClipboard.dmg](https://github.com/Huseyinkayaw/HexClipboard/raw/main/release/HexClipboard.dmg)**
2. Open the DMG and drag **HexClipboard** into the **Applications** folder.
3. Open HexClipboard. Because the app is free and not notarized by Apple, macOS shows *"HexClipboard" Not Opened — Apple could not verify…*. Click **Done**.
4. Open **System Settings → Privacy & Security**, scroll down to *"HexClipboard" was blocked…* and click **Open Anyway**, then enter your Mac password. You only need to do this once.
5. When asked, allow **Accessibility** (for direct paste) in System Settings → Privacy & Security.

Prefer Terminal? Steps 3–4 can be replaced with:

```bash
xattr -dr com.apple.quarantine /Applications/HexClipboard.app
```

SHA-256 of the DMG: `b53689313c7f7d053f843d933e80f00035aa8355c233b8e78e5c355f84e58514`

Updates are signed with the same identity, so the permissions you granted stay in place after updating.

## Features
- History for text, links and images — copy anywhere with ⌘C and it shows up here
- Open shortcut (default **⌃⌘V**, configurable in Settings)
- Paste the selected item straight into the app you're working in with `↩`; quick pick with `⌘1…9`
- Pin items, keep pinned items when clearing, pause recording
- Drag-and-drop shelf
- The panel can stay open while you work (closes with Esc), can be moved and resized from its edges, and reopens where you left it (Settings → Window)
- Ignores content copied from password managers
- Data is stored only in `~/Documents/HexClipboard`

## Lightweight
- Memory: about 16 MB in the background (10,000 saved items: about 170–200 MB).
- CPU while idle: about 0.07%. It reads only the clipboard's change counter twice a second, and the content only when it changes.
- Writes to disk only when you copy something, at most once every 0.3 s; images are stored as separate files.

Measured on an Apple Silicon Mac with macOS’s own per-process counters (the “Memory” column in Activity Monitor).

## Privacy & security
- Makes no network connections.
- History is stored only on this Mac in `~/Documents/HexClipboard` (readable only by your user account), excluded from Spotlight and iCloud sync. It is not encrypted, so pause recording before copying sensitive text if needed.
- Skips anything copied from password managers (concealed/transient clipboard types).
- Opens only `http`, `https` and `mailto` links.

## Build from source
Requirements: macOS 14+, Apple Silicon, Xcode Command Line Tools.

```bash
./build.sh               # build and install to /Applications
./build.sh --no-install  # build only
./release.sh             # build, verify the signature, create release/HexClipboard.dmg
```

## More Hex apps
[HexDock](https://github.com/Huseyinkayaw/HexDock) · [HexNote](https://github.com/Huseyinkayaw/HexNote) · [HexShot](https://github.com/Huseyinkayaw/HexShot) · [HexCam](https://github.com/Huseyinkayaw/HexCam) · [HexFont](https://github.com/Huseyinkayaw/HexFont)

---

## Türkçe

<p align="center">macOS menü çubuğunda çalışan, tamamen yerel bir <b>pano geçmişi</b> uygulaması. Kopyaladığınız yazıları, linkleri ve görselleri saklar; tek kısayolla geri getirip yapıştırmanızı sağlar.</p>

<p align="center"><a href="https://github.com/Huseyinkayaw/HexClipboard/raw/main/release/HexClipboard.dmg"><b>⬇ HexClipboard.dmg dosyasını indirin</b></a> &nbsp;·&nbsp; macOS 14+ &nbsp;·&nbsp; Apple Silicon &nbsp;·&nbsp; Ücretsiz ve açık kaynak</p>

**Kurulum ve ilk açılış** (macOS 14+, Apple Silicon / M1 ve üstü)

1. **[⬇ HexClipboard.dmg dosyasını indirin](https://github.com/Huseyinkayaw/HexClipboard/raw/main/release/HexClipboard.dmg)**
2. DMG'yi açın ve **HexClipboard**'ı **Uygulamalar** klasörüne sürükleyin.
3. HexClipboard'ı açın. Uygulama ücretsiz olduğu ve Apple tarafından onaylanmadığı için macOS *"HexClipboard" Açılmadı — Apple … doğrulayamadı* uyarısı gösterir. **Bitti**'ye basın.
4. **Sistem Ayarları → Gizlilik ve Güvenlik**'i açın, aşağı inip *"HexClipboard" engellendi* satırındaki **Yine de Aç**'a tıklayın ve Mac şifrenizi girin. Bu yalnızca bir kez yapılır.
5. İstendiğinde Sistem Ayarları → Gizlilik ve Güvenlik'ten **Erişilebilirlik** (doğrudan yapıştırma için) izni verin.

Terminal kullanıyorsanız 3–4. adımların yerine: `xattr -dr com.apple.quarantine /Applications/HexClipboard.app`

DMG SHA-256: `b53689313c7f7d053f843d933e80f00035aa8355c233b8e78e5c355f84e58514`

Güncellemeler aynı imzayla yayınlanır: verdiğiniz izinler güncellemeden sonra da korunur.

**Özellikler**
- Yazı, link ve görsel geçmişi — herhangi bir yerde ⌘C yapın, burada görünür
- Açma kısayolu (varsayılan **⌃⌘V**, ayarlardan değiştirilebilir)
- `↩` ile seçilen öğeyi çalıştığınız uygulamaya doğrudan yapıştırma, `⌘1…9` ile hızlı seçim
- Öğeleri sabitleme, temizlerken sabitlenenleri koruma, kaydı duraklatma
- Sürükle-bırak paneli
- Panel siz çalışırken açık kalabilir (Esc ile kapanır), taşınabilir, kenarlarından boyutlandırılabilir ve bıraktığınız yerde açılır (Ayarlar → Pencere)
- Parola yöneticilerinden kopyalananları kaydetmez
- Veriler yalnızca `~/Documents/HexClipboard` klasöründe durur

**Hafiflik**
- Bellek: arka planda yaklaşık 16 MB (10.000 kayıtlı öğeyle yaklaşık 170–200 MB).
- Boştayken işlemci: yaklaşık %0,07. Saniyede iki kez yalnızca panonun değişiklik sayacına bakar; içeriği yalnızca değiştiğinde okur.
- Diske yalnızca bir şey kopyaladığınızda, en fazla 0,3 saniyede bir yazar; görseller ayrı dosyalarda tutulur.

Apple Silicon bir Mac'te macOS'un işlem başına sayaçlarıyla ölçülmüştür (Etkinlik Monitörü'ndeki “Bellek” sütunu).

**Gizlilik ve güvenlik**
- İnternete bağlanmaz.
- Geçmiş yalnızca bu Mac'te, `~/Documents/HexClipboard` klasöründe durur (yalnızca sizin kullanıcınız okuyabilir); Spotlight ve iCloud eşitlemesi dışında tutulur. Şifrelenmez; hassas bir şey kopyalayacaksanız kaydı duraklatabilirsiniz.
- Parola yöneticilerinden kopyalananları kaydetmez.
- Yalnızca `http`, `https` ve `mailto` linklerini açar.

**Kaynaktan derleme:** macOS 14+, Apple Silicon ve Xcode Command Line Tools gerekir. `./build.sh` derler ve `/Applications`'a kurar; `./build.sh --no-install` yalnızca derler; `./release.sh` imzayı doğrular ve `release/HexClipboard.dmg` kurulum dosyasını üretir.

**Diğer Hex uygulamaları:** [HexDock](https://github.com/Huseyinkayaw/HexDock) · [HexNote](https://github.com/Huseyinkayaw/HexNote) · [HexShot](https://github.com/Huseyinkayaw/HexShot) · [HexCam](https://github.com/Huseyinkayaw/HexCam) · [HexFont](https://github.com/Huseyinkayaw/HexFont)
