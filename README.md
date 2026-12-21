# PisunOS (live)

Arch-based live distro with KDE Plasma, x86_64 only.

## Build on GitHub (no local setup needed)
1. Create a free GitHub account and a new repository.
2. Upload the contents of this folder to the repository (drag and drop works on the GitHub website).
3. Open the **Actions** tab. The "Build PisunOS ISO" workflow runs automatically. You can also start it manually with "Run workflow".
4. When it finishes (roughly 30 to 90 minutes), open the run and download the `pisunos-iso` artifact.
5. Write the ISO to a USB stick with Rufus or Ventoy.

## Build on Arch Linux
    sudo pacman -S archiso
    sudo mkarchiso -v -w work -o out .

## Notes
- Live login: user `pisun`, password `pisun`. Autologin into Plasma.
- Contains no VM guest tools.
- Archiso images aren't Secure Boot signed, so disable Secure Boot to boot them.
