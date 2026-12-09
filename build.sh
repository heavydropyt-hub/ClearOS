#!/bin/bash
set -eux
set -o pipefail
apt-get install -y live-build debootstrap git ca-certificates xorriso squashfs-tools mtools doofstools syslinux syslinux-common isolinus grub-pc-bin grub-efi-amd64-bin
lb config --dsitribution trixie --architectures amd64 --archive-areas "main contrib non-free-firmware" --debian-installer none --bootappend-livbe "boot=live components quiet splash"
lb build 2>&1 | tee build.log
ls -lh *.iso
