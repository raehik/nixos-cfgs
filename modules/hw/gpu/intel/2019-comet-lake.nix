# Intel video drivers & settings for Comet Lake processors (10th gen, 2019).
# See: https://nixos.wiki/wiki/Intel_Graphics
#    , https://wiki.nixos.org/wiki/Intel_Graphics

{ pkgs, ... }:

{

  services.xserver.videoDrivers = ["intel"];
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver
      # intel-vaapi-driver # alternative to intel-media-driver
      # ^ apparently works better for Chromium-based browsers (untested 2026)
      # intel-media-sdk # for QSV hardware accel
      # ^ 2026-08-02: EOL, CSVs/insecure. shite
    ];
  };

  environment.sessionVariables = { LIBVA_DRIVER_NAME = "iHD"; };
  # ^ with intel-media-driver
  # environment.sessionVariables = { LIBVA_DRIVER_NAME = "i965"; };
  # ^ with intel-vaapi-driver (untested as of 2026-08-02)


}
