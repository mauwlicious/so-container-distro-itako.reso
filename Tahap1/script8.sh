# Buat deskripsi tema distro-splash.plymouth
cat << 'EOF' > /usr/share/plymouth/themes/distro-splash/distro-splash.plymouth
[Plymouth Theme]
Name=Distro Custom Splash
Description=Splash screen kustom tugas proyek Sistem Operasi
ModuleName=script
[script]
ImageDir=/usr/share/plymouth/themes/distro-splash
ScriptFile=/usr/share/plymouth/themes/distro-splash/distro-splash.script
EOF

# Buat skrip tampilan distro-splash.script
cat << 'EOF' > /usr/share/plymouth/themes/distro-splash/distro-splash.script
Window.SetBackgroundTopColor(0.08, 0.10, 0.14);
Shell
Shell
Window.SetBackgroundBottomColor(0.05, 0.06, 0.09);
logo.image = Image("logo-distro.png");
logo.sprite = Sprite(logo.image);
logo.sprite.SetX(Window.GetWidth() / 2 - logo.image.GetWidth() / 2);
logo.sprite.SetY(Window.GetHeight() / 2 - logo.image.GetHeight() / 2);
logo.sprite.SetOpacity(1);
EOF

# Aktifkan tema sebagai default Plymouth dan bangun ulang initramfs
date-alternatives --install \
 /usr/share/plymouth/themes/default.plymouth default.plymouth \
 /usr/share/plymouth/themes/distro-splash/distro-splash.plymouth 200
update-alternatives --set default.plymouth \
 /usr/share/plymouth/themes/distro-splash/distro-splash.plymouth
update-initramfs -u -k all
