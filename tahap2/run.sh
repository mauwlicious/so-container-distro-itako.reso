#!/bin/bash
IMG="${1:-$HOME/br-out/images}"
KVM=""
[ -w /dev/kvm ] && KVM="-enable-kvm"

exec qemu-system-x86_64 $KVM -M pc -m 1024 -smp 2 -nographic \
  -kernel "$IMG/bzImage" \
  -drive file="$IMG/rootfs.ext2",if=virtio,format=raw \
  -append "rootwait root=/dev/vda console=ttyS0" \
  -net nic,model=virtio -net user
