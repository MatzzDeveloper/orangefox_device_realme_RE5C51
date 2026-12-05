# OrangeFox Recovery Device Tree — Realme C51s (`RMX3765` / `RE5C51`)

Device tree OrangeFox Recovery (`fox_12.1`) untuk **Realme C51s** (`RMX3765` / codename `RE5C51`, chipset **Unisoc Tiger T612 / UMS9230**, board `ums9230_hulk`).

## Spesifikasi Teknis (Hasil Dump Perangkat)
- **Model / Device:** `RMX3765` / `RE5C51`
- **Chipset / Board:** Unisoc T612 (`ums9230` / `ums9230_hulk`)
- **Arsitektur:** ARM64 (`arm64-v8a`), Android 15 (GKI 5.15, Header v4)
- **Partisi Recovery:** Berada di **`vendor_boot`** (100 MB, A/B, Dynamic Partitions `super` / `group_unisoc`)
- **Layar:** 720x1600 (`sprd_backlight`, max brightness `4095`)
- **Prebuilt:** Termasuk `dtb.img` + 166 modul kernel bawaan (`.ko` display, touchscreen, USB, eMMC, trusty) dari `vendor_boot_a.img`.

---

## Cara Build Otomatis di GitHub Actions (Gratis)
1. Buat repository baru di GitHub (misalnya `orangefox_device_realme_RE5C51`).
2. Push isi folder ini ke repository tersebut:
   ```bash
   cd ~/orangefox_device_realme_RE5C51
   git init
   git add .
   git commit -m "Initial OrangeFox device tree for Realme C51s (RMX3765 / RE5C51)"
   git branch -M main
   git remote add origin https://github.com/<USERNAME>/<REPO>.git
   git push -u origin main
   ```
3. Buka tab **Actions** di repository GitHub kamu.
4. Pilih workflow **Build OrangeFox Recovery (Realme C51s / RMX3765)** lalu klik **Run workflow**.
5. Tunggu build selesai (~20–40 menit), lalu unduh hasil `vendor_boot.img` (dan `.zip` jika tersedia) dari bagian **Artifacts**.

---

## Cara Flash (WAJIB Sudah Unlock Bootloader!)
> **PERINGATAN:** Jangan pernah flash `vendor_boot.img` jika bootloader masih LOCKED! Pastikan kamu sudah menyimpan backup `~/rmx3765_dump` di laptop.

1. Masuk ke mode **Fastboot / Bootloader** di HP.
2. Nonaktifkan verifikasi `vbmeta` menggunakan `vbmeta_a.img` bawaan (agar tidak kena bootloop AVB):
   ```bash
   fastboot --disable-verity --disable-verification flash vbmeta vbmeta_a.img
   ```
3. Flash OrangeFox ke partisi `vendor_boot`:
   ```bash
   fastboot flash vendor_boot vendor_boot.img
   ```
4. Reboot langsung ke Recovery:
   ```bash
   fastboot reboot recovery
   ```

## Catatan & Troubleshooting Awal
- **Kalau gagal boot / layar gelap:** Flash kembali `vendor_boot_a.img` bawaan (`fastboot flash vendor_boot vendor_boot_a.img`) dari folder backup `~/rmx3765_dump` untuk mengembalikan recovery asli.
- **Dekripsi `/data`:** Karena Realme C51s Android 15 memakai Unisoc `keymint-2.0` + FBE v2 `inlinecrypt`, jika dekripsi `/data` belum otomatis berjalan pada build pertama, kamu tetap bisa menggunakan MicroSD / USB-OTG atau `adb sideload` di OrangeFox, lalu kirim log `/tmp/recovery.log` untuk kita sempurnakan.
