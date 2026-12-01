{ inputs, ... }:

let
    name = baseNameOf (toString ./.);
in
{
    flake.modules.generic.${name} = { lib, ... }: {
        options.cfg.${name} = {
            enable = lib.mkEnableOption name;
        };
    };

    flake.modules.nixos.${name} = { config, lib, ... }: let self = config.cfg.${name}; in {
        config = lib.mkIf self.enable {
            cfg.appimage.enable = true;
        };
    };

    flake.modules.homeManager.${name} = { config, lib, pkgs, ... }: let self = config.cfg.${name}; in {
        config = lib.mkIf self.enable {
            home.packages = [
                (let
                    pname = "lichii";
                    # Tracks the latest release; bump with `nix flake update lichii`
                    version = "latest";
                    src = inputs.lichii;
                    contents = pkgs.appimageTools.extract { inherit pname version src; };
                in pkgs.appimageTools.wrapType2 {
                    inherit pname version src;
                    extraInstallCommands = ''
                        install -Dm444 ${contents}/io.github.zortos293.lichii.desktop -t $out/share/applications
                        install -Dm444 ${contents}/io.github.zortos293.lichii.png -t $out/share/icons/hicolor/256x256/apps
                    '';
                })
            ];

            cfg.save.home.dirs = [
                ".config/lichii"
                ".local/share/lichii"
                ".cache/lichii"
            ];
        };
    };
}
