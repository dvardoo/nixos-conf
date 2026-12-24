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
      hashcat
      seclists
      hcxtools
      nmap
      exploitdb
      dirb
      gobuster
      binwalk
      yara
      cvemap
      kernel-hardening-checker

      # Networking
      wireguard-tools

      # Virtualization
      virt-viewer
      gnome-boxes

      # CLI tools
      bat
      wget
      nix-search-cli
      ansible
      tmux
      pdfgrep
      caligula
      unrar
      ouch
      magic-wormhole

      # GUI tools
      onionshare-gui
      flameshot
      gnome-network-displays
      localsend
      scrcpy

      # Documents
      texmaker
      texliveFull
      nextcloud-client
      papers
      drawio

      # Media
      jellyfin-desktop
      finamp
      yt-dlp
      svtplay-dl
      vlc

      # Communication
      discord
      signal-desktop
      teams-for-linux

      # Gaming
      #steam needs service?
      #lutris check up
      #heroiclauncher check up
      #somekindofminecraft launcher ?
    ];

    sessionVariables = {
      # Common session variables
      # EDITOR = "nvim";
    };
  };

  programs.home-manager.enable = true;
}
