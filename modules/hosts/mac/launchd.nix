{ ... }:
{
  dendritic.modules.darwin.launchd =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      baseMappings = lib.unique config.system.keyboard.userKeyMapping;
      leftControl = 30064771296;
      fn = 1095216660483;
      builtInMappings = baseMappings ++ [
        {
          HIDKeyboardModifierMappingSrc = leftControl;
          HIDKeyboardModifierMappingDst = fn;
        }
        {
          HIDKeyboardModifierMappingSrc = fn;
          HIDKeyboardModifierMappingDst = leftControl;
        }
      ];
      setBuiltInMapping = ''
        /usr/bin/hidutil property --matching '{"Built-In":true,"PrimaryUsagePage":1,"PrimaryUsage":6}' \
          --set '${builtins.toJSON { UserKeyMapping = builtInMappings; }}'
      '';
    in
    {
      # nix-darwin sets the shared map on all devices during activation.
      system.activationScripts.keyboard.text = lib.mkAfter setBuiltInMapping;

      launchd.user.agents = {
        keyboard-remap.serviceConfig = {
          ProgramArguments = [
            (toString (
              pkgs.writeShellScript "keyboard-remap" ''
                set -e
                /usr/bin/hidutil property --set '${builtins.toJSON { UserKeyMapping = baseMappings; }}'
                ${setBuiltInMapping}
              ''
            ))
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
