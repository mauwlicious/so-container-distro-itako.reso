#!/bin/sh
TARGET_DIR="$1"
B="$TARGET_DIR/opt/bundle/rootfs"

rm -rf "$TARGET_DIR/opt/bundle"
mkdir -p "$B/bin" "$B/lib" "$B/proc" "$B/sys" "$B/dev" "$B/etc" "$B/tmp"

cp -a "$TARGET_DIR/bin/busybox" "$B/bin/"
for a in sh ls cat ps hostname id mount echo sleep; do
    ln -sf busybox "$B/bin/$a"
done

cp -a "$TARGET_DIR"/lib/*.so* "$B/lib/"
ln -sfn lib "$B/lib64"
echo "Halo dari dalam container! TOKEN: <0810>" > "$B/etc/motd"
