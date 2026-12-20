{
    inputs = {
        nixpkgs = {
            url = "github:NixOS/nixpkgs/nixos-unstable";
        };

        flake-parts = {
            url = "github:hercules-ci/flake-parts";
        };

        import-tree = {
            url = "github:vic/import-tree";
        };

        home-manager = {
            url = "github:nix-community/home-manager";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        preservation = {
            url = "github:nix-community/preservation";
        };

        nvim = {
            url = "github:jadc/nvim";
        };

        pi = {
            url = "github:jadc/pi";
        };

        lumiere = {
            url = "github:aduverger/lumiere";
            flake = false;
        };

        noctalia = {
            url = "github:noctalia-dev/noctalia-shell/cachix";
        };

        helium = {
            url = "github:oxcl/nix-flake-helium-browser";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        nix-cachyos-kernel = {
            url = "github:xddxdd/nix-cachyos-kernel/release";
        };

        lichii = {
            url = "file+https://github.com/zortos293/Lichii/releases/latest/download/lichii-linux-x86_64.AppImage";
            flake = false;
        };
    };

    outputs = inputs:
        inputs.flake-parts.lib.mkFlake { inherit inputs; } {
            systems = inputs.nixpkgs.lib.systems.flakeExposed;
            imports = [
                inputs.flake-parts.flakeModules.modules
                ./profiles
                (inputs.import-tree ./modules)
            ];
        };
}
