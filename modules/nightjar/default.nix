{ ... }:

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
                    pname = "nightjar";
                    # Bump version and hash for new releases:
                    # nix store prefetch-file https://github.com/RamazanKara/nightjar/releases/download/v<ver>/nightjar-desktop-<ver>-x86_64.AppImage
                    version = "7.9.7";
                    src = pkgs.fetchurl {
                        url = "https://github.com/RamazanKara/nightjar/releases/download/v${version}/nightjar-desktop-${version}-x86_64.AppImage";
                        hash = "sha256-Zl8+3dLwu/tskrhWKX9y25GARpsV0iovojpil+l/ksU=";
                    };
                    contents = pkgs.appimageTools.extract { inherit pname version src; };
                in pkgs.appimageTools.wrapType2 {
                    inherit pname version src;
                    extraPkgs = p: with p; [ libva libopus vulkan-loader ];
                    extraInstallCommands = ''
                        install -Dm444 ${contents}/io.github.ramazankara.nightjar.desktop -t $out/share/applications
                        cp -r ${contents}/usr/share/icons $out/share/
                    '';
                })
            ];

            cfg.save.home.dirs = [
                ".config/nightjar"
            ];
        };
    };
}
