# pasang Plymouth dan paket kernel Linux agar file kernel dan initramfs tersedia di /boot
apt install -y plymouth plymouth-themes linux-image-generic linux-headers-generic Buat folder tema Plymouth lalu drag-and-drop logo-distro.png ke dalam terminal Cubic dan klik Copy
mkdir -p /usr/share/plymouth/themes/distro-splash
cd /usr/share/plymouth/themes/distro-splash
