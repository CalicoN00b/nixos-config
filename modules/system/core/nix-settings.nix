{
    self,
    inputs,
    ...
}: {
    flake.nixosModules.nix-settings = {...}: {
        nix = {
            settings = {
                experimental-features = ["nix-command" "flakes"];
                warn-dirty = false;
            };

            gc = {
                automatic = true;
                persistent = true;
                dates = "weekly";
                options = "--delete-old";
            };
        };

        nixpkgs.config.allowUnfree = true;
    };
}
