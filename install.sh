#!/usr/bin/env bash

# hyprland
sudo pacman -Syu --noconfirm --needed xdg-desktop-portal-hyprland xdg-desktop-portal-gtk hyprpolkitagent qt5-wayland qt6-wayland hyprland sddm wl-clipboard udiskie hyprlauncher snapper cliphist

# waybar and sys tools bluetooth, network, notifications
sudo pacman -Syu --noconfirm --needed waybar otf-font-awesome pipewire wireplumber alsa-utils pipewire-jack pipewire-pulse swaync bluetui pavucontrol btop snapper git ufw tufw openssh 

# terminal and neovim
sudo pacman -Syu --noconfirm --needed ghostty ttf-noto-nerd starship bash-completion fastfetch man-db tldr neovim luarocks

# yazi
sudo pacman -Syu --noconfirm --needed yazi ffmpeg 7zip jq poppler ripgrep fzf zoxide resvg imagemagick file ueberzugpp 

# programms
sudo pacman -Syu --noconfirm --needed chromium vlc vlc-plugin-chromecast 

