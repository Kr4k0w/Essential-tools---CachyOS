#!/bin/bash

set -e

echo "=== Atualizando CachyOS ==="
sudo pacman -Syu

echo "=== Instalando via PACMAN (pulando já instalados) ==="
sudo pacman -S --needed \
obsidian onlyoffice-bin calibre foliate \
neovim emacs wireshark-qt nmap zenmap scrcpy \
gimp krita handbrake obs-studio \
btop gparted gnome-disk-utility \
brave-browser chromium wine \
remmina \
telegram-desktop discord \
vlc spotify-launcher flameshot qbittorrent \
mission-center \ blender

echo "=== Instalando via PARU (AUR, pulando já instalados) ==="
paru -S --needed \
vmware-workstation vmware-keymaps \
sublime-text-4 vscodium-bin caido-desktop linuxtoys-bin \
microsoft-edge-stable-bin zen-browser-bin \
ipscan-bin riseup-vpn-git session-desktop-bin \
bazaar \
anydesk-bin megasync \
tutanota-desktop proton-mail \
brew-git flatseal gearlever zoom droidcam webcamoid peazip anki pcsx2 proton-vpn-gtk-app libx11-mr293 duckstation zapzap \ visual-studio-code-bin slack-desktop teamviewer anydesk-bin \ github-desktop-bin


sudo pacman -S --needed htop iotop iftop hdparm mlocate traceroute tree \
ipcalc mtr whois bind-tools net-tools ncdu curl grc \
bash-completion fzf nmap lm_sensors rtorrent links iputils \
bmon tcpdump ethtool iptraf-ng mutter qbittorrent filezilla \
remmina rdesktop icedtea-web jre-openjdk kolourpaint --noconfirm

paru -S sipcalc bgpq4 airgeddon wifite2 reaver --noconfirm


#if you need change to libx11
#
#Denaro, KeepassXC, Mulvad browser, and mulvad vpn are installed by flatpak

echo "=== Pós-instalação ==="
sudo usermod -aG wireshark $USER

echo "=== Concluído ✅ Reinicie o sistema ==="
