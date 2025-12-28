


sudo pacman -Syu --noconfirm
sudo pacman -S --noconfirm --needed git base-devel

echo "Installing yay..."
git clone https://aur.archlinux.org/yay.git
cd yay
makepkg -si --noconfirm

echo "Installing Hyprland and essentials..."
sudo pacman -S --noconfirm hyprland hyprlock hyprland-qt-support xdg-desktop-portal-hyprland rofi waybar networkmanager playerctl brightnessctl wl-clipboard cliphist grim slurp swappy ntfs-3g exfatprogs ufw nautilus ly redshift-gtk 

sudo systemctl enable --now ufw
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw enable
sudo ufw allow ssh

echo "Installing Audio tools..."
sudo pacman -S --noconfirm pipewire pipewire-alsa pipewire-pulse pipewire-jack wireplumber alsa-utils pavucontrol-qt

echo "Installing GPU drivers..."
sudo pacman -S --noconfirm mesa lib32-mesa vulkan-radeon lib32-vulkan-radeon mesa-utils amd-ucode

echo "Installing common apps..."
sudo pacman -S --noconfirm firefox discord vlc obs-studio 
yay -S --noconfirm spotify-launcher telegram-desktop mullvad-vpn google-chrome

echo "Installing Fonts..."
yay -S --noconfirm nerd-fonts-*
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/JetBrains/JetBrainsMono/master/install_manual.sh)"

echo "Installing Gaming tools..."
sudo pacman -S --noconfirm steam wine winetricks dxvk lutris vkd3d wine-mono wine-gecko jre-openjdk jre17-openjdk jre8-openjdk minecraft-launcher gamemode vinegar
sudo archlinux-java set java-17-openjdk
winetricks corefonts wininet dotnet48

echo "Installing Code tools..."
sudo pacman -S --noconfirm zsh neovim fastfetch clang gdb lld nodejs npm rustup htop filezilla cmake python python-pip tmux
chsh -s $(which zsh) $USER
yay -S --noconfirm visual-studio-code-bin surrealist-bin android-studio
rustup default stable
curl -fsSL https://bun.sh/install | bash
curl -sSf https://install.surrealdb.com | sh
curl -sS https://starship.rs/install.sh | sh
eval "$(starship init zsh)"

echo "Installing Linux zen kernel..."
sudo pacman -Syu --noconfirm
sudo pacman -S --noconfirm linux-zen linux-zen-headers

sudo systemctl enable ly

echo "Setup Complete! Please reboot your system."

