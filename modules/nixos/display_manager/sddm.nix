{ pkgs, minesddm, ... }:
{
  # Display manager
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    #package = pkgs.kdePackages.sddm;
    theme = "minesddm";
  };

  # Minesddm theme + runtime deps (replaces upstream nixosModule, which uses the
  # deprecated `pkgs.system` and triggers an evaluation warning on 26.11).
  environment.systemPackages = with pkgs; [
    minesddm.packages.${stdenv.hostPlatform.system}.default
    qt5.qtbase
    qt5.qtquickcontrols2
    qt5.qtgraphicaleffects
    kdePackages.layer-shell-qt
  ];
}
