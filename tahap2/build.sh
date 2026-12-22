#!/bin/bash
set -e
BR_VER="2025.02.20"
REPO="$(cd "$(dirname "$0")" && pwd)"
WORK="${WORK:-$HOME/br-work}"
mkdir -p "$WORK" && cd "$WORK"

export BR2_DL_DIR="$WORK/dl"
mkdir -p "$BR2_DL_DIR"

if [ ! -d "buildroot-$BR_VER" ]; then
   wget -nc "https://buildroot.org/downloads/buildroot-$BR_VER.tar.gz"
   tar xf "buildroot-$BR_VER.tar.gz"

fi

cd "buildroot-$BR_VER"
make O="$WORK/out" BR2_EXTERNAL="$REPO" container_defconfig
make O="$WORK/out" -j"$(nproc)"
echo "Selesai. Image ada di $WORK/out/images. Jalankan: $REPO/run.sh $WORK/out/images"
