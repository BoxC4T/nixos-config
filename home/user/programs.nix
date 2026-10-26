{
  pkgs,
  pkgs-unstable,
  ...
}: {
  nixpkgs = {
    config = {
      allowUnfree = true;
      allowUnfreePredicate = _: true;
    };
  };

  home.packages = with pkgs; [
    legcord
    pkgs-unstable.rstudio
    nur.repos.souheab.open-pencil
    udisks2
    unzip
    deploy-rs
    zed-editor
    ripgrep
    gh-markdown-preview
    gh
    lazygit
    brightnessctl
    power-profiles-daemon
    pulseaudioFull
    pavucontrol
    networkmanagerapplet
    obsidian
    equicord
    blueman
    hyprpicker
    hyprshot
    krita
    nur.repos.trev.helium
    github-desktop
    pkgs-unstable.freecad
    pkgs-unstable.feishin
    xschem
  ];
}
