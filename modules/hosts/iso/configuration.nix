{lib, ...}: {
    # nixos.wiki/wiki/Creating_a_NixOS_live_CD
    flake.nixosModules.iso-configuration = {modulesPath, ...}: {
        imports = [(modulesPath + "/installer/cd-dvd/installation-cd-minimal.nix")];

        boot.zfs.forceImportRoot = false;
        nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

        services.displayManager.autoLogin = {
            enable = true;
            user = "igalaviz";
        };
    };
}
