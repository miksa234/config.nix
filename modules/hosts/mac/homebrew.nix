{ ... }:
{
  dendritic.modules.darwin.homebrew =
    { ... }:
    {
      homebrew = {
        enable = true;
        user = "mika";
        prefix = "/opt/homebrew";
        brews = [
          "cocoapods"
          "fastlane"
          "watchman"
          "xcodes"
        ];
        casks = [
          "spotify"
        ];
        onActivation = {
          autoUpdate = true;
          upgrade = true;
          cleanup = "zap";
        };
      };
    };
}
