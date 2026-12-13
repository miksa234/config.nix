{ ... }:
{
  dendritic.modules.darwin.launchd = { config, pkgs, ... }: {
    launchd.user.agents = {
      keyboard-remap.serviceConfig = {
        ProgramArguments = [
          "/usr/bin/hidutil"
          "property"
          "--set"
          ''{"UserKeyMapping":[{"HIDKeyboardModifierMappingDst":30064771125,"HIDKeyboardModifierMappingSrc":30064771172},{"HIDKeyboardModifierMappingDst":1095216660483,"HIDKeyboardModifierMappingSrc":30064771296},{"HIDKeyboardModifierMappingDst":30064771296,"HIDKeyboardModifierMappingSrc":1095216660483}]}''
        ];
        RunAtLoad = true;
      };

      stats.serviceConfig = {
        ProgramArguments = [ "${pkgs.stats}/bin/stats" ];
        RunAtLoad = true;
      };

      dmenu-mac-clipboard.serviceConfig = {
        ProgramArguments = [
          "${config.home-manager.users.mika.home.path}/bin/dmenu-mac-clipboard-watch"
        ];
        RunAtLoad = true;
        KeepAlive = true;
        ProcessType = "Background";
      };
    };
  };
}
