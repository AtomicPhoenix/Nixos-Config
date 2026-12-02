{pkgs-unstable, ...}: {
  wayland.windowManager.hyprland = {
    # Enable Hyprland wayland compositor
    enable = true;
    package = pkgs-unstable.hyprland;

    # Whether to enable XWayland
    xwayland.enable = true;

    # Enable hyprland-session.target on hyprland startup
    systemd.enable = true;

    # Generate Lua Config
    configType = "lua";

    extraConfig = builtins.readFile ./hyprland.lua;
    # # Load existing Lua configuration
    # extraLuaFiles = {
    #   "user-config" = {
    #     content = ./hyprland.lua;
    #     autoLoad = true;
    #   };
    # };
  };
}
