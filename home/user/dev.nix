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
    go
    rustc
    cargo
  ];
}
