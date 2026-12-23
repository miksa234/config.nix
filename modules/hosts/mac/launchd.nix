{ ... }:
{
  dendritic.modules.darwin.launchd =
    {
      config,
      pkgs,
      ...
    }:
    {
      launchd.user.agents = {
        keyboard-remap.serviceConfig = {
          ProgramArguments = [
            "/usr/bin/hidutil"
            "property"
            "--set"
            (builtins.toJSON { UserKeyMapping = config.system.keyboard.userKeyMapping; })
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
