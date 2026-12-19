{
    self,
    inputs,
    ...
}: {
    flake.nixosModules.legionix-configuration = {pkgs, ...}: {
        imports = [./_hardware-configuration.nix];

        networking.hostName = "legionix";
        system.stateVersion = "26.11";

        boot.loader.grub = {
            default = "saved";
            useOSProber = true;
        };

        # services.xserver.videoDrivers = [
        #     "nvidia"
        # ];

        # hardware.nvidia = {
        #     open = false;
        #     gsp.enable = true;
        #     branch = "stable";
        #     nvidiaSettings = true;
        #     modesetting.enable = true;
        #     prime = {
        #         sync.enable = true;
        #         intelBusId = "PCI:0@0:2:0";
        #         nvidiaBusId = "PCI:2@0:0:0";
        #     };
        # };
    };
}
