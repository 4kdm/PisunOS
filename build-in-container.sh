#!/usr/bin/env bash
set -euo pipefail
pacman-key --init
pacman-key --populate archlinux
pacman -Syu --noconfirm archiso
mkarchiso -v -w /tmp/archiso-work -o /work/out /work
