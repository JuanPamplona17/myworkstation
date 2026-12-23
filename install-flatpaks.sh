FLATPAKS=(
  "be.alexandervanhee.gradia"
  "com.github.tchx84.Flatseal"
  "com.mattjakeman.ExtensionManager"
  "com.ranfdev.DistroShelf"
  "io.dbeaver.DBeaverCommunity"
  "io.github.diegopvlk.Cine"
  "io.github.htkhiem.Euphonica"
  "io.missioncenter.MissionCenter"
  "org.keepassxc.KeePassXC"
  "org.localsend.localsend_app"
  "org.nickvision.tubeconverter"
  "org.onlyoffice.desktopeditors"
  "us.zoom.Zoom"
  "org.mozilla.thunderbird"
  "org.mozilla.firefox"
  "org.gnome.World.PikaBackup"
  "com.vscodium.codium"
)

for pak in "${FLATPAKS[@]}"; do
  if ! flatpak list | grep -i "$pak" &> /dev/null; then
    echo "Installing Flatpak: $pak"
    flatpak install --noninteractive "$pak"
  else
    echo "Flatpak already installed: $pak"
  fi
done
