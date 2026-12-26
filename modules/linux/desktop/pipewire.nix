{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Sound Open Firmware
    sof-firmware
    pulseaudio # provides `pactl`, but wpctl privated by wireplumber is better
    # gui tool
    helvum
    pavucontrol
    alsa-utils
    pipewire.jack
  ];

  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;
  };
}

