{ pkgs, ... }:

{
  imports = [
    ./git.nix
    ./fonts.nix
    #./browsers.nix
    ./keepassxc.nix
    #./keepassxc-wrapped.nix
    #./break-reminders.nix
    ./update-service.nix
    #../stylix.nix
    ./alacritty.nix
    ./obsidian.nix
    ./zed-editor.nix
  ];

  nixpkgs.config.allowUnfree = true;
  stylix.targets.gtksourceview.enable = false; # Try to fix slow rebuilds https://github.com/nix-community/stylix/issues/2223

  home = {
    username = "dvardo";
    homeDirectory = "/home/dvardo";
    stateVersion = "25.05";

    packages = with pkgs; [
      # User packages for all hosts
      # Security
      #keepassxc
      authenticator
      veracrypt
      yubikey-manager

      # Tools
      hashcat
      seclists
      hcxtools
      nmap
      exploitdb
      dirb
      gobuster
      binwalk
      yara
      bat
      wget
      nix-search-cli
      virt-viewer
      gnome-boxes
      ansible
      scrcpy
      #alacritty
      nextcloud-client
      wireguard-tools
      kitty
      tmux
      flameshot
      vlc
      onionshare-gui
      drawio
      magic-wormhole
      papers
      pdfgrep
      caligula
      localsend
      unrar
      #obsidian
      texmaker
      texliveFull

      # Communication
      discord
      signal-desktop
      teams-for-linux

      # Gaming
      #steam needs service?
      #lutris check up
      #heroiclauncher check up
      #somekindofminecraft launcher ?

      # Entertainment
      jellyfin-desktop
      finamp
    ];

    sessionVariables = {
      # Common session variables
      # EDITOR = "nvim";
    };
  };

  programs.home-manager.enable = true;
}
