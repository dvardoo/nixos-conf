{ ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ../../profiles/default-server.nix
      #inputs.home-manager.nixosModules.default
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Set static IP
  #networking.interfaces.ens18.ipv4.addresses = [
  #  {
  #    address = "";
  #    prefixLength = 24;
  #  }
  #];
  #networking.defaultGateway = "";
  #networking.nameservers = [""];

  # Use DHCP
  networking.interfaces.ens18.useDHCP = true;

  networking.hostName = "monitor"; # Define your hostname.

  #home-manager = {
    # pass inputs to home-manager modules
    #extraSpecialArgs = { inherit inputs; };
    #users = {
    #  "dvardo" = import ./home.nix;
    #};
  #};

  system.stateVersion = "26.11"; # Did you read the comment?
}
