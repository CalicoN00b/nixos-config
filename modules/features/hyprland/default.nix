{
    self,
    inputs,
    moduleWithSystem,
    ...
}: {
    flake.nixosModules.hyprland = moduleWithSystem ({
        self',
        pkgs,
        ...
    }: {
        imports = with self.nixosModules; [
            kitty
            rofi
            hyprpaper
            hyprlock
            quickshell
        ];

        programs.hyprland = {
            enable = true;
            package = self'.packages.hyprland;
        };

        environment.systemPackages = with pkgs; [
            vlc
            wl-clipboard
        ];

        environment.sessionVariables = {
            NIXOS_OZONE_WL = 1;
        };

        services.xserver.enable = true;
        services.displayManager.defaultSession = "hyprland";
    });

    perSystem = {
        pkgs,
        self',
        ...
    }: {
        packages.hyprland = inputs.wrapper-modules.wrappers.hyprland.wrap {
            inherit pkgs;

            runtimePkgs = with self'.packages;
                [
                    {
                        data = kitty;
                        prefix = true;
                    }
                    {
                        data = rofi;
                        prefix = true;
                    }
                    {
                        data = hyprpaper;
                        prefix = true;
                    }
                    {
                        data = quickshell;
                        prefix = true;
                    }
                    {
                        data = hyprlock;
                        prefix = true;
                    }
                ]
                ++ (with pkgs; [
                    brightnessctl
                ]);

            "hyprland.lua".content = ''
                require("config")
                require("binds")
                require("autostart")
                require("animations")

                local handle = io.popen("hostname")
                local hostname = "nixos" -- Default fallback

                -- If there is a hostname at all
                if handle then
                    local result = handle:read("*l") -- Read the first line
                    handle:close()
                    if result then
                        hostname = result:gsub("%s+", "") -- Remove whitespace/newlines
                    end
                end

                -- This does mean a system needs to define a non-default hostname
                -- This just protects against the errors when using the iso
                if (hostname ~= "nixos") then
                    require(hostname)
                end
            '';

            lua.dirs = [
                ./modules
                ./hosts
            ];
        };
    };
}
