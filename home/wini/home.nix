{ config, pkgs, lib, inputs, system, ... }: {
  home.username = "wini";
  home.homeDirectory = "/home/wini";
  home.stateVersion = "24.11";

  programs.home-manager.enable = true;
 
  home.pointerCursor = {
    name = "Bibata-Modern-Classic";
    package = pkgs.bibata-cursors;
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  imports = [
    inputs.zen-browser.homeModules.twilight
    ../../modules/lazyvim.nix
    # ../../modules/hyprland.nix
    ../../modules/niri.nix
    ../../modules/ohmyzsh.nix
    ../../modules/languages.nix
    ../../modules/mpd.nix
  ];

  # programs.zen-browser.enable = true;

  # symlink for the .dotfile of lazyvim
  xdg.configFile."nvim".source = config.lib.file.mkOutOfStoreSymlink
  "${config.home.homeDirectory}/nixos-config/dotfiles/nvim";

  # symlink for the .dotfile of ghostty
  xdg.configFile."ghostty/config".source = config.lib.file.mkOutOfStoreSymlink
  "${config.home.homeDirectory}/nixos-config/dotfiles/ghostty/config";

  # noctalia shell symlink config
  xdg.configFile."noctalia/settings.json".source = lib.mkForce (config.lib.file.mkOutOfStoreSymlink
  "${config.home.homeDirectory}/nixos-config/dotfiles/noctalia/settings.json");
  
  # symlink for rmpc 
  xdg.configFile."rmpc/config.ron".source = config.lib.file.mkOutOfStoreSymlink
  "${config.home.homeDirectory}/nixos-config/dotfiles/rmpc/config.ron";

  programs.git = {
    enable = true;
    settings = {
      user.name = "wini";
      user.email = "enzoparlangem@gmail.com";
      init.defaultBranch = "main";
      # gpg.format = null;
    };
  };

  nixpkgs.config.allowUnfree = true;

  home.packages = with pkgs; [
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.twilight
    obsidian
    rmpc
    tree
    prismlauncher
    audacity
    loupe
    zip
    unzip
    kdePackages.kolourpaint
    obs-studio
    google-chrome
    discord
    codex
    pkgs.mixxx
    protonvpn-gui
    wireguard-tools
    (inputs.nixpkgs-stable.legacyPackages.${pkgs.stdenv.hostPlatform.system}.openshot-qt.overrideAttrs (old: {
     postPatch = (old.postPatch or "") + ''
      substituteInPlace src/windows/export.py \
          --replace-fail 'if icon:' 'if icon is not None:'
      '';
      
    }))
    vscode
  ];
}
