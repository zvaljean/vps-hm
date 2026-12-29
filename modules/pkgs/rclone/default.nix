{
  config,
  pkgs,
  lib,
  ...
}: {
  _class = "homeManager";
  programs.rclone = {
    enable = true;
  };

  options.rclone = {
    enable = lib.mkEnableOption "the rclone trigger";
  };

  config = lib.mkIf config.rclone.enable {
    home.packages = [pkgs.rclone];
    home.activation.rcloneConfig = lib.hm.dag.entryAfter ["writeBoundary"] ''
      install -Dm600 ${./rclone.conf} "$HOME/.config/rclone/rclone.conf"
    '';
  };
}
