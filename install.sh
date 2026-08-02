#!/usr/bin/env bash
sudo -v
while true; do sudo -n true; sleep 60; kill -0 "$$" || exit; done 2>/dev/null &

# copy dotfiles
mkdir -p ~/.config
cp -r ~/System/dotfiles/* ~/.config/

# install packages
sudo pacman -Syu --noconfirm --needed xdg-desktop-portal-hyprland xdg-desktop-portal-gtk hyprpolkitagent qt5-wayland qt6-wayland hyprland sddm plymouth otf-font-awesome pipewire wireplumber alsa-utils pipewire-jack pipewire-pulse bluetui pavucontrol btop git ufw openssh base-devel ghostty ttf-noto-nerd starship bash-completion fastfetch man-db tldr neovim luarocks yazi ffmpeg 7zip jq poppler ripgrep fzf zoxide resvg imagemagick file ueberzugpp nvidia-open cliphist openssh tree-sitter-cli grim slurp wl-clipboard jq satty tesseract tesseract-data-deu tesseract-data-eng wf-recorder mpv tree fd

#install paru AUR helper
git clone https://aur.archlinux.org/paru.git /tmp/paru
(cd /tmp/paru && makepkg -si --noconfirm)
rm -rf /tmp/paru

# install AUR packages
paru -S --noconfirm --needed noctalia-shell brave-origin-bin castnow-git

# add UFW profile for castnow and enable it
sudo mkdir -p /etc/ufw/applications.d/
sudo cp ~/System/ufw-castnow /etc/ufw/applications.d/
sudo ufw allow Castnow

# configure bashrc
cat << 'EOF' >> ~/.bashrc
export EDITOR="nvim"
export VISUAL="nvim"
eval "$(starship init bash)"
EOF

# sddm config
sudo cp -r ~/System/sddm.conf.d /etc/

# plymouth setup and nvidia specifics as well as keyboard layout in disk encryption
sudo sed -i.bak '/^MODULES=/s/)/ nvidia nvidia_modeset nvidia_uvm nvidia_drm)/' /etc/mkinitcpio.conf
sudo sed -i.bak '/^HOOKS=/c\HOOKS=(base udev sd-vconsole plymouth autodetect modconf kms keyboard block encrypt filesystems fsck)' /etc/mkinitcpio.conf

# kernel parameters
sudo sed -i 's/\<rw\>/\0 quiet splash nvidia-drm.modeset=1 nvidia-drm.fbdev=1/' /etc/kernel/cmdline

sudo cp -r ~/System/janschply /usr/share/plymouth/themes/
sudo plymouth-set-default-theme janschply
sudo systemctl enable sddm

sudo mkinitcpio -P
