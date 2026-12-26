{ ... }:
{
  nix.settings = {
    download-buffer-size = 1024 * 1024 * 1024; # 1 GiB
    experimental-features = [
      "nix-command"
      "flakes"
    ];
  };

  # Weekly cleanup, keeps 30 days of generations
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };

  # Enable nix-ld for classic python environments
  programs.nix-ld.enable = true;
}