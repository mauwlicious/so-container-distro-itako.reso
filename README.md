# ITAKO RESO OS (`ItakoResoOS`)

Distro Linux kustom berbasis **Ubuntu Desktop (`amd64`)** dengan lingkungan desktop ringan **XFCE** dan **LightDM**, yang dirancang khusus sebagai sistem operasi siap pakai bagi **pengembang aplikasi berbasis container (*Container Developer*)**.

> **Proyek Kelompok Mata Kuliah Sistem Operasi (SO)**  
> **Topik:** Kelompok 4 — Topik 5 Distro Pengembang Container  
> **Tahap:** Tahap 1 (Kustomisasi Distro & Pembuatan ISO)

---

## Tentang Proyek

**ITAKO RESO OS** memadukan lingkungan desktop yang ringan dengan ekosistem *container* modern secara bawaan. Dengan mengganti desktop GNOME bawaan Ubuntu ke **XFCE**, konsumsi sumber daya (RAM dan CPU) saat *idle* dapat ditekan seminimal mungkin sehingga sumber daya mesin dapat dialokasikan secara optimal untuk menjalankan *container engine*, membangun *image*, dan menguji isolasi jaringan maupun *control groups* (`cgroups`).

Seluruh proses modifikasi sistem diotomatisasi melalui **10 skrip shell modular** (`script1.sh` hingga `script10.sh`) di dalam lingkungan *chroot* **Cubic**, sehingga ISO dapat dibangun ulang secara konsisten dan terukur.

---

## Ringkasan Spesifikasi Sistem

| Komponen | Keterangan |
| :--- | :--- |
| **Nama Distro** | ITAKO RESO OS (`ItakoResoOS`) |
| **Distro Induk** | Ubuntu Desktop (`amd64`) |
| **Alat Pembangun ISO** | Cubic (*Custom Ubuntu ISO Creator*) |
| **Desktop Environment** | XFCE (`xfce4`, `xfce4-terminal`, `xfce4-whiskermenu-plugin`) |
| **Display Manager** | LightDM (`lightdm-gtk-greeter`) dengan *Live Autologin* (`ubuntu`) |
| **Boot Splash** | Plymouth kustom (`distro-splash`) |
| **Paket Dihapus** | 10 entri paket GNOME3, GDM3, aplikasi perkantoran, multimedia, dan game |
| **Paket Dipasang** | 14 paket utama pengembangan container, isolasi kernel, dan utilitas CLI |
| **Zona Waktu & Bahasa** | `Asia/Makassar` (WITA) · `en_US.UTF-8` & `id_ID.UTF-8` |
| **First Login Automation** | `/usr/local/bin/first-login.sh` (sapaan sistem & informasi kernel) |

---

## Daftar Paket yang Disertakan

### 1. Paket Pengembangan Container & Utilitas Sistem (14 Paket)
- **Container Engine & Runtime:** `docker.io`, `podman`, `runc`
- **Image Build & Registry:** `buildah`, `skopeo`
- **Kernel Isolation & Network:** `cgroup-tools`, `iproute2`
- **Development & Debugging:** `git`, `curl`, `vim`, `htop`, `jq`, `build-essential`, `python3`

### 2. Paket Desktop, Installer & Boot
- **Desktop & Greeter:** `xfce4`, `xfce4-terminal`, `xfce4-whiskermenu-plugin`, `thunar-archive-plugin`, `lightdm`, `lightdm-gtk-greeter`
- **Live System & Installer:** `ubiquity`, `ubiquity-frontend-gtk`, `casper`
- **Kernel & Boot Splash:** `plymouth`, `plymouth-themes`, `linux-image-generic`, `linux-headers-generic`

### 3. Paket yang Dihapus
`ubuntu-desktop`, `gnome-shell`, `gdm3`, `libreoffice*`, `rhythmbox*`, `thunderbird*`, `aisleriot`, `gnome-mahjongg`, `gnome-mines`, `gnome-sudoku`

---

## Cara Membangun Ulang ISO (Reproducibility)

1. **Clone repositori:**
   ```bash
   git clone <URL_REPOSITORI_KELOMPOK>
   cd itako-reso-os
   ```
2. **Inisialisasi proyek di Cubic:**
   - Buka aplikasi **Cubic**, pilih folder proyek baru dan berkas ISO **Ubuntu Desktop (`amd64`)** asli.
   - Isi halaman **Project**: Custom Disk Name `ITAKO RESO OS 1.0`, Filename `itako-reso-os-1.0-amd64.iso`, Volume Label `ITAKO_RESO_OS`.
3. **Salin aset dan skrip ke terminal chroot Cubic:**
   ```bash
   mkdir -p /usr/share/backgrounds/distro-custom /usr/share/plymouth/themes/distro-splash
   cp tahap1/assets/wallpaper.jpeg /usr/share/backgrounds/distro-custom/wallpaper.jpeg
   cp tahap1/assets/logo-distro.png /usr/share/plymouth/themes/distro-splash/logo-distro.png
   ```
4. **Jalankan skrip secara berurutan:**
   ```bash
   cd tahap1/scripts
   chmod +x *.sh
   ./script1.sh && ./script2.sh && ./script3.sh && ./script4.sh && ./script5.sh
   ./script6.sh && ./script7.sh && ./script8.sh && ./script9.sh && ./script10.sh
   ```
5. **Generate & Verifikasi ISO:**
   - Klik **Next** hingga tahap **Generate** di Cubic, lalu verifikasi hasil ISO:
   ```bash
   ls -lh itako-reso-os-1.0-amd64.iso
   sha256sum itako-reso-os-1.0-amd64.iso
   ```

---

## Tim Pengembang & Pembagian Commit

1. **Novita** (`script1.sh`) — Aktivasi repositori & penghapusan GNOME3/bloatware
2. **Marlina** (`script2.sh`) — Instalasi paket container, XFCE, & konfigurasi LightDM
3. **Andra** (`script3.sh`) — Pemeliharaan paket installer Ubiquity & live-boot Casper
4. **Aya** (`script4.sh`) — Konfigurasi default session XFCE & autologin Live USB
5. **Fadly** (`script5.sh`) — Penyiapan direktori wallpaper, izin akses, & symlink XFCE
6. **Munir** (`script6.sh`) — Konfigurasi wallpaper `/etc/skel` & greeter LightDM
7. **Fitra** (`script7.sh`) — Instalasi Plymouth, kernel generik, & folder tema splash
8. **Naya** (`script8.sh`) — Tema Plymouth (`distro-splash`) & pembaruan `initramfs`
9. **Maulana** (`script9.sh`) — Kurasi dan instalasi 14 paket inti pengembang container
10. **Dilmu** (`script10.sh`) — Zona waktu `Asia/Makassar`, locale, & skrip `first-login.sh`
