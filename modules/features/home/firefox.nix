{ inputs, ... }:
{
  dendritic.modules.home.firefox =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      home.packages = lib.optionals pkgs.stdenv.hostPlatform.isDarwin [
        (pkgs.writeShellScriptBin "firefox" ''
          exec "${config.programs.firefox.package}/Applications/Firefox.app/Contents/MacOS/firefox" "$@"
        '')
      ];

      programs.firefox = {
        enable = true;
        package =
          if pkgs.stdenv.hostPlatform.isDarwin then pkgs.firefox-bin-unwrapped else pkgs.firefox-bin;
        profiles = {
          frame = {
            id = 0;
            name = "frame";
            isDefault = true;
            settings = {
              "browser.toolbars.bookmarks.visibility" = "always";
              "browser.download.start_downloads_in_tmp_dir" = false;
              "browser.download.lastDir" = config.home.homeDirectory;
            };
          };
        };
      };
    };
}
