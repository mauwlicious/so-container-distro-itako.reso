# Bahasa dan Zona Waktu Bawaan
ln -sf /usr/share/zoneinfo/Asia/Makassar /etc/localtime
echo "Asia/Makassar" > /etc/timezone
locale-gen en_US.UTF-8 id_ID.UTF-8
update-locale LANG=en_US.UTF-8

#Skrip Pertama Kali Login 
mkdir -p /usr/local/bin /etc/skel/.config/autostart
cat << 'EOF' > /usr/local/bin/first-login.sh
#!/bin/bash
FLAG="$HOME/.first_login_done"
if [ ! -f "$FLAG" ]; then
 xfce4-terminal --hold -e "bash -c 'echo Selamat datang di ItakoResoOS!; uname -a; echo Konfigurasi awal berhasil dijalankan.'"
 touch "$FLAG"
fi
EOF
chmod +x /usr/local/bin/first-login.sh
cat << 'EOF' > /etc/skel/.config/autostart/first-login.desktop
[Desktop Entry]
Type=Application
Name=First Login Setup
Exec=/usr/local/bin/first-login.sh
X-GNOME-Autostart-enabled=true
EOF

#Bangun ulang initramfs agar logo boot ikut masuk
update-initramfs -u -k all
