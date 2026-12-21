#!/usr/bin/env bash
set -euo pipefail

pacman-key --init
pacman-key --populate archlinux
pacman -Syu --noconfirm archiso

# Start from the official releng profile (has all boot configs and the archiso hook)
rm -rf /tmp/profile
cp -r /usr/share/archiso/configs/releng /tmp/profile

# Overlay PisunOS files on top
cp /work/profiledef.sh /work/packages.x86_64 /work/pacman.conf /tmp/profile/
cp -r /work/airootfs/. /tmp/profile/airootfs/

mkarchiso -v -w /tmp/archiso-work -o /work/out /tmp/profile
