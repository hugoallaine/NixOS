{ pkgs, ... }:
{
  home.packages = with pkgs;
  [
    gcr_4
    seahorse
  ];
}