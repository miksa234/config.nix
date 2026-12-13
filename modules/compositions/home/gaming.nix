{ config, ... }:
let
  modules = config.dendritic.modules.home;
in
{
  dendritic.modules.home.gaming = {
    imports = [
      modules.noctalia
      modules.niri
      modules.ghostty
      modules.dmenu-niri
      modules.theme
    ];
  };

  dendritic.configurations.home.gaming = {
    system = "x86_64-linux";
    module = modules.gaming;
  };
}
