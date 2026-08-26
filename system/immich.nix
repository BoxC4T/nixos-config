{pkgs-unstable, ...}: {
  services.immich = {
    enable = true;

    mediaLocation = "/mnt/immich-drive/server-files/SSD1_sda1/Gallery/immich";
    host = "0.0.0.0";
    port = 2283;

    package = pkgs-unstable.immich;

    database = {
      enable = true;
      createDB = true;
      name = "immich";
    };
  };
}
