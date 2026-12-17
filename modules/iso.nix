{
    self,
    inputs,
    ...
}: {
    # nixos.wiki/wiki/Creating_a_NixOS_live_CD
    flake.nixosModules.iso = {modulesPath, ...}: {
        imports = [(modulesPath + "/installer/cd-dvd/installation-cd-minimal.nix")];
    };
}
