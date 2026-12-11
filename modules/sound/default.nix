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

    flake.modules.nixos.${name} = { config, lib, pkgs, username, ... }: let self = config.cfg.${name}; in {
        config = lib.mkIf self.enable {
            security.rtkit.enable = true;
            services.pipewire = {
                enable = true;
                alsa.enable = true;
                alsa.support32Bit = true;
                pulse.enable = true;

                # Keep USB microphones' headphone jacks from becoming the default output.
                wireplumber.extraConfig."51-mic-not-default-sink" = {
                    "monitor.alsa.rules" = [
                        {
                            matches = [
                                {
                                    "media.class" = "Audio/Sink";
                                    "device.form-factor" = "microphone";
                                }
                            ];
                            actions.update-props = {
                                "priority.driver" = 100;
                                "priority.session" = 100;
                            };
                        }
                    ];
                };
            };

            environment.systemPackages = [ pkgs.pipewire.jack ];

            # Add user to audio group
            users.users.${username}.extraGroups = [ "audio" ];
        };
    };
}
