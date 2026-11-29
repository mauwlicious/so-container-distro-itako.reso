 Buat folder wallpaper dan pindah ke dalamnya
mkdir -p /usr/share/backgrounds/distro-custom
cd /usr/share/backgrounds/distro-custom

# Atur izin file dan folder agar bisa dibaca oleh layanan LightDM 
chmod 755 /usr/share/backgrounds/distro-custom
chmod 644 /usr/share/backgrounds/distro-custom/wallpaper.jpeg

# Buat symlink ke backdrop bawaan XFCE sebagai fallback:
ln -sf /usr/share/backgrounds/distro-custom/wallpaper.jpeg
/usr/share/backgrounds/xfce/xfce-verticals.png
ln -sf /usr/share/backgrounds/distro-custom/wallpaper.jpeg
/usr/share/backgrounds/xfce/xfce-shapes.svg
