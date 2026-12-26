{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    xdpyinfo
  ];

  services.xserver.dpi = 123;
}
