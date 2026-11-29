# update repo chroot
apt update
apt-add-repository universe
apt-add-repository multiverse 

# Hapus GNOME3, GDM 3 dan aplikasi bawaan berat yang tidak relevan
apt purge -y ubuntu-desktop gnome-shell gdm3 \
 libreoffice* rhythmbox* thunderbird* \
 aisleriot gnome-mahjongg gnome-mines gnome-sudoku
apt autoremove -y


