{ inputs, ... }:
{
  options.dendritic = with inputs.nixpkgs.lib; {
    modules = {
      nixos = mkOption {
        type = types.lazyAttrsOf types.deferredModule;
        default = { };
      };

      darwin = mkOption {
        type = types.lazyAttrsOf types.deferredModule;
        default = { };
      };

      home = mkOption {
        type = types.lazyAttrsOf types.deferredModule;
        default = { };
      };
    };

    data = mkOption {
      type = types.lazyAttrsOf types.raw;
      default = { };
    };

    configurations = {
      nixos = mkOption {
        type = types.lazyAttrsOf (
          types.submodule {
            options = {
              module = mkOption {
                type = types.deferredModule;
              };

              system = mkOption {
                type = types.str;
              };
            };
          }
        );
        default = { };
      };

      darwin = mkOption {
        type = types.lazyAttrsOf (
          types.submodule {
            options = {
              module = mkOption {
                type = types.deferredModule;
              };

              system = mkOption {
                type = types.str;
              };
            };
          }
        );
        default = { };
      };

      home = mkOption {
        type = types.lazyAttrsOf (
          types.submodule {
            options = {
              module = mkOption {
                type = types.deferredModule;
              };

              system = mkOption {
                type = types.str;
              };

            };
          }
        );
        default = { };
      };
    };
  };
}
