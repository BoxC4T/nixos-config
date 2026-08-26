{pkgs, ...}: {
  imports = [
    ./hardware-configuration.nix
    ./modules
  ];

  system.stateVersion = "26.05";

  services.ocis = {
    enable = true;
    package = pkgs.nur.repos.ataraxiasjel.ocis_7-bin;
    address = "127.0.0.1";
    port = 9200;
    url = "https://127.0.0.1:9200";
  };
}
