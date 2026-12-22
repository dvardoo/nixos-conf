{ ... }:
{
  programs.nh = {
    enable = true;
    flake = "/home/dvardo/nixos-conf";
    clean = {
      enable = true;
      dates = "weekly";
      extraArgs = "--keep-since 14d --keep 5";
    };
  };
}
