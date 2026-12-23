{ self, inputs, moduleWithSystem, ... }:

{
    flake.nixosModules.fastfetch = moduleWithSystem({ self', ... }: {
        environment.systemPackages = [
            self'.packages.fastfetch
        ];
    });

    perSystem = { pkgs, ... }: {
        packages.fastfetch = inputs.wrapper-modules.lib.wrapPackage {
            inherit pkgs;
            package = pkgs.fastfetch;
            flags = {
                "--config" = "examples/7";
            };
        };
    };
}
