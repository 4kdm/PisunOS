#!/usr/bin/env bash
# Runs inside the live image chroot during the build.
set -eu

systemctl enable NetworkManager.service
systemctl enable sddm.service

# Live user, auto-logged-in by SDDM. Password: pisun
useradd -m -G wheel -s /bin/bash pisun
echo "pisun:pisun" | chpasswd
echo "root:pisun" | chpasswd
sed -i 's/^# %wheel ALL=(ALL:ALL) ALL/%wheel ALL=(ALL:ALL) ALL/' /etc/sudoers

sed -i 's/^#en_US.UTF-8/en_US.UTF-8/' /etc/locale.gen
locale-gen
echo "LANG=en_US.UTF-8" > /etc/locale.conf

rm -f /root/customize_airootfs.sh
