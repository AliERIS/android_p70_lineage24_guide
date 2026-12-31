# Lenovo P70-A (`p70` / MT6752) — LineageOS 24.0 (Android 17)

Lenovo P70-A (`p70` / `pisety` / MediaTek MT6752 64-bit) için **LineageOS 24.0 (Android 17 / `CP2A.260605.016`)** önizleme, kurulum, yama ve derleme rehberi.

> [!IMPORTANT]
> Bu port `lineage-24.0` (`lineage_p70-cp2a-userdebug`, `WITH_ADB_INSECURE=true`) tabanlıdır. Linux `3.10.108-pie+` çekirdeği modern `MADV_WIPEONFORK`, cgroup v2/blkio, Binder SELinux SID, `epoll_pwait2`, `/metadata` bölümü, eBPF, legacy ION/Gralloc 2.0 ve non-Treble `linkerconfig` uyumluluğunu doğrudan sağlamadığı için platform yamalarının [`patches/`](patches/) üzerinden uygulanması gerekir.

## Ekran Görüntüleri

<table>
  <tr>
    <td align="center"><img src="screenshots/01-home.png" width="160" alt="Ana Ekran"/><br/><sub><b>Ana Ekran</b></sub></td>
    <td align="center"><img src="screenshots/02-app-drawer.png" width="160" alt="Uygulama Çekmecesi"/><br/><sub><b>Uygulama Çekmecesi</b></sub></td>
    <td align="center"><img src="screenshots/03-quick-settings.png" width="160" alt="Hızlı Ayarlar"/><br/><sub><b>Hızlı Ayarlar</b></sub></td>
    <td align="center"><img src="screenshots/04-settings.png" width="160" alt="Ayarlar"/><br/><sub><b>Ayarlar</b></sub></td>
  </tr>
  <tr>
    <td align="center"><img src="screenshots/05-about-phone.png" width="160" alt="Telefon Hakkında"/><br/><sub><b>Telefon Hakkında</b></sub></td>
    <td align="center"><img src="screenshots/06-android-version.png" width="160" alt="Android 17"/><br/><sub><b>Android 17 / LineageOS 24.0</b></sub></td>
    <td align="center"><img src="screenshots/07-p70-tuner-cpu.png" width="160" alt="P70 Tuner CPU"/><br/><sub><b>P70 Tuner (CPU &amp; Profiller)</b></sub></td>
    <td align="center"><img src="screenshots/08-p70-tuner-gpu.png" width="160" alt="P70 Tuner GPU"/><br/><sub><b>P70 Tuner (Mali-T760 GPU)</b></sub></td>
  </tr>
  <tr>
    <td align="center"><img src="screenshots/09-webgl.png" width="160" alt="WebGL Testi"/><br/><sub><b>WebGL Desteği</b></sub></td>
    <td align="center"><img src="screenshots/10-youtube.png" width="160" alt="YouTube Oynatma"/><br/><sub><b>YouTube Video Oynatma</b></sub></td>
    <td align="center"><img src="screenshots/11-battery.png" width="160" alt="Pil Durumu"/><br/><sub><b>Pil ve Şarj</b></sub></td>
    <td align="center"><img src="screenshots/12-storage.png" width="160" alt="Depolama"/><br/><sub><b>Depolama (16 GB)</b></sub></td>
  </tr>
</table>

## Hazır Derlenmiş Dosyalar (Releases)

Kendi derlemenizi almak istemiyorsanız [**Releases**](../../releases) sayfasından hazır derlenmiş dosyaları indirebilirsiniz (`v20261231`):

| Dosya | Açıklama |
|---|---|
| `lineage-24.0-20261231-UNOFFICIAL-p70.zip` | TWRP üzerinden kurulabilir LineageOS 24.0 ROM paketi (`801 MB`) |
| `boot.img` | Çekirdek ve ramdisk içeren `boot` imajı (`8.4 MB`) |
| `lineage-24.0-20261231-UNOFFICIAL-p70.zip.sha256sum` | SHA-256 doğrulama özeti |

### TWRP Üzerinden Kurulum

1. İndirdiğiniz ZIP dosyasının bütünlüğünü doğrulayın:
   ```bash
   sha256sum -c lineage-24.0-20261231-UNOFFICIAL-p70.zip.sha256sum
   ```
2. Cihazda TWRP açın ve temiz kurulum için **Wipe > Format Data** (veya Wipe: `Dalvik / ART Cache`, `Cache`, `System`, `Data`) yapın.
3. ZIP paketini cihaza atıp kurun veya ADB Sideload kullanın:
   ```bash
   adb sideload lineage-24.0-20261231-UNOFFICIAL-p70.zip
   ```
4. İsteğe bağlı olarak Android 17 uyumlu GApps paketini flaşlayın, ardından **Reboot System** seçin (ilk açılış birkaç dakika sürebilir).

## Durum ve Özellikler

- **Temel Sistem:** Android 17 (`CP2A.260605.016`, `eng.p3ngu1` `userdebug/test-keys`) / LineageOS `24.0-20261231-UNOFFICIAL-p70`
- **Çekirdek:** Linux `3.10.108-pie+` (`P70_pie_defconfig`, `system.img` `2053001760` bayt `< 2048 MiB`)
- **Öne Çıkan Android 17 Uyarlamaları:**
  - **Skia / HWUI Mali-T760 GPU düzeltmesi (`external/skia`):** `HardwareBitmap` / `AHardwareBuffer` ikonlarında Mali-T760 `AS2` / `JOB_READ_FAULT` oluşmasını engelleyen `GrAHardwareBufferImageGenerator` uyarlaması (başlatıcı ve uygulama çekmecesi ikonları sorunsuz render edilir)
  - **`P70 Tuner` (dahili sistem uygulaması):** MT6752 8x Cortex-A53 CPU frekans/governor/HPS çekirdek sınırı (`468–1690 MHz`) ve Mali-T760 GPU DVFS frekans/eşik kontrolü (`728 MHz`e kadar) + açılışta profil uygulama desteği (`init.mt6752.rc` sysfs izinleriyle)
  - **Grafik & Web:** Mali-T760 GPU, `720x1280` ekran, Jelly tarayıcıda WebGL ve YouTube video oynatma doğrulandı
  - **Bağlantı & Donanım:** Wi-Fi (IPv4 + IPv6, `mediatek_driver_cmd_nl80211.c` Android 17 `nl80211` güncellemesi), Bluetooth, Pil & USB şarj, `libion` legacy ve `libui` legacy gralloc Bayrakları, `BufferItemConsumer` GUI shim'leri (`libshim_gui.cpp`), Android 17 `pcc_component` SELinux uyumlu `net.te`, `libmnl_netlink` ve `fs_mgr` legacy fstab köprüsü
- **Bilinen Sınırlamalar / Devam Edenler:**
  - **IMEI / RIL:** Test cihazında NVRAM IMEI verisi boş (`AT+CGSN` boş dönüyor); ayrıca Android 17 `GsmCdmaPhone` içinde `MODEM < 2.1` (`getImei`) + `handleRadioOn()` sırasında `getDeviceIdentity()` zamanlaması henüz uyarlanmadığı için Ayarlar'da `IMEI` / `IMEI SV` `Bilinmiyor` görünmektedir.
  - **AVF Linux Terminal VM:** Linux `3.10.108` çekirdeğinde KVM / `vhost-vsock` / EL2 hypervisor bulunmadığı için desteklenmez.

## Depo Yapısı (`lineage-24.0`)

| Yol (`los24/` içinde) | GitHub Deposu | Dal |
|---|---|---|
| `device/lenovo/p70` | [`AliERIS/android_device_lenovo_p70`](https://github.com/AliERIS/android_device_lenovo_p70/tree/lineage-24.0) | `lineage-24.0` |
| `vendor/lenovo/p70` | [`AliERIS/proprietary_vendor_lenovo_p70`](https://github.com/AliERIS/proprietary_vendor_lenovo_p70/tree/lineage-24.0) | `lineage-24.0` |
| `hardware/lenovo/p70` | [`AliERIS/android_hardware_lenovo_p70`](https://github.com/AliERIS/android_hardware_lenovo_p70/tree/lineage-24.0) | `lineage-24.0` |
| `kernel/lenovo/p70` | [`AliERIS/android_kernel_lenovo_pisety`](https://github.com/AliERIS/android_kernel_lenovo_pisety/tree/lineage-24.0) | `lineage-24.0` |

## Kaynaktan Derleme

### 1. Derleme Konteyneri (Opsiyonel)

Modern dağıtımlarda LineageOS 24.0 araç zinciri gereksinimleri için [`Containerfile`](Containerfile) ve [`run-in-builder.sh`](run-in-builder.sh) kullanılabilir:

```bash
podman build -t los24-builder -f Containerfile .
```

### 2. LineageOS 24.0 Kaynağını ve P70 Depolarını Eşitleme

```bash
mkdir -p los24 && cd los24
repo init -u https://github.com/LineageOS/android.git -b lineage-24.0 --git-lfs
mkdir -p .repo/local_manifests
cp ../local_manifests/p70.xml .repo/local_manifests/
repo sync -c --no-clone-bundle --no-tags -j$(nproc)
cd ..
```

### 3. Platform Yamalarını Uygulama

[`patches/apply.sh`](patches/apply.sh) betiği [`patches/`](patches/) altındaki LineageOS 24.0 platform yamalarını (37 adet) ve opsiyonel çekirdek yamasını (`kernel.patch`) sırayla uygular:

```bash
./patches/apply.sh los24
```

Yamaları geri almak için:

```bash
./patches/apply.sh los24 --reverse
```

### 4. ROM Derleme

Konteyner kabuğunda (`./run-in-builder.sh` içinde) veya doğrudan derleme ortamında:

```bash
cd los24
source build/envsetup.sh
breakfast p70
m bacon
```

Derleme çıktıları `los24/out/target/product/p70/` dizininde (`lineage-24.0-*-UNOFFICIAL-p70.zip` ve `boot.img`) oluşacaktır.
