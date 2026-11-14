# MacTahoe look (GNOME)

[gtk theme](https://github.com/vinceliuice/MacTahoe-gtk-theme) · [icons + cursors](https://github.com/vinceliuice/MacTahoe-icon-theme)

```bash
sudo apt install -y sassc libglib2.0-dev-bin libxml2-utils gnome-tweaks gnome-shell-extensions

mkdir -p ~/.local/src && cd ~/.local/src
git clone --depth 1 https://github.com/vinceliuice/MacTahoe-gtk-theme.git
git clone --depth 1 https://github.com/vinceliuice/MacTahoe-icon-theme.git
(cd MacTahoe-gtk-theme && ./install.sh -o solid -l)   # solid = no liquid glass
(cd MacTahoe-icon-theme && ./install.sh && cd cursors && ./install.sh)

# drop white-tile icons so the apps' own icons show
cd ~/.local/share/icons/MacTahoe/apps/scalable && rm -f nvim.svg waterfox.svg google-chrome.svg
gtk-update-icon-cache -f -q ~/.local/share/icons/MacTahoe

gnome-extensions enable user-theme@gnome-shell-extensions.gcampax.github.com  # or add it to enabled-extensions, then log out
gsettings set org.gnome.shell.extensions.user-theme name 'MacTahoe-Dark-solid'
gsettings set org.gnome.desktop.interface gtk-theme 'MacTahoe-Dark-solid'
gsettings set org.gnome.desktop.interface icon-theme 'MacTahoe-dark'
gsettings set org.gnome.desktop.interface cursor-theme 'MacTahoe-cursors'
gsettings set org.gnome.desktop.wm.preferences button-layout 'close,minimize,maximize:'

D=org.gnome.shell.extensions.dash-to-dock
gsettings set $D dock-position 'BOTTOM'
gsettings set $D extend-height false
gsettings set $D dash-max-icon-size 48
gsettings set $D dock-fixed false
gsettings set $D intellihide true
```

Log out once. Chrome: Settings → Appearance → GTK + "Use system title bar and borders".
