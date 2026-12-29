{
  pkgs,
  lib,
  config,
  inputs,
  ...
}: {
  # https://devenv.sh/basics/
  # env.GREET = "devenv";
  env = {
    RCLONE_CONFIG_PASS = config.secretspec.secrets.rclone_cf_passwd or "";
  };

  imports = [
    ./devops/basic
  ];
}
