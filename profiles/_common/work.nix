# Command-line Applications

{ lib, ... }:

{
    cfg = lib.mkDefault {
        style.gui.enable = false;

        archivers.enable = true;
        bat.enable = true;
        direnv.enable = true;
        envs.enable = true;
        exiftool.enable = true;
        eza.enable = true;
        ffmpeg.enable = true;
        fzf.enable = true;
        git.enable = true;
        btop.enable = true;
        hyperfine.enable = true;
        imagemagick.enable = true;
        lldb.enable = true;
        lumiere.enable = true;
        poppler.enable = true;
        ripgrep.enable = true;
        rsync.enable = true;
        herdr.enable = true;
        xdg.enable = true;
        zoxide.enable = true;
        zsh.enable = true;
    };
}
