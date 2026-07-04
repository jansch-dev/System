#!/usr/bin/env bash

# copy dotfiles
cp -r dotfiles ~/.config/

# hyprland
sudo pacman -Syu --noconfirm --needed xdg-desktop-portal-hyprland xdg-desktop-portal-gtk hyprpolkitagent qt5-wayland qt6-wayland hyprland sddm plymouthotf-font-awesome pipewire wireplumber alsa-utils pipewire-jack pipewire-pulse bluetui pavucontrol btop git ufw openssh base-devel

# terminal and neovim
sudo pacman -Syu --noconfirm --needed ghostty ttf-noto-nerd starship bash-completion fastfetch man-db tldr neovim luarocks

# yazi
sudo pacman -Syu --noconfirm --needed yazi ffmpeg 7zip jq poppler ripgrep fzf zoxide resvg imagemagick file ueberzugpp

#install paru AUR helper
git clone https://aur.archlinux.org/paru.git
cd paru
makepkg -si

# install nocalia shell
sudo paru -S noctalia-shell --noconfirm --needed

# programms
sudo paru -S brave-origin-bin --noconfirm --needed

# configure bashrc
cat << 'EOF' >> ~/.bashrc
export EDITOR="nvim"
export VISUAL="nvim"
eval "$(starship init bash)"
EOF
source ~/.bashrc

# sddm config
sudo cp -r sddm.conf.d /etc/

# plymouth setup and nvidia specifics as well as keyboard layout in disk encryption
sudo sed -i.bak '/^MODULES=/s/)/ nvidia nvidia_modeset nvidia_uvm nvidia_drm)/' /etc/mkinitcpio.conf
sudo sed -i.bak '/^HOOKS=/c\HOOKS=(base systemd plymouth autodetect modconf kms keyboard sd-vconsole block sd-encrypt filesystems fsck)' /etc/mkinitcpio.conf

# kernel parameters
sudo sed -i 's/\<rw\>/\0 quiet splash nvidia-drm.modeset=1 nvidia-drm.fbdev=1/' /etc/kernel/cmdline

sudo mkinitcpio -P
