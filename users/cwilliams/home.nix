{
  stateVersion ? "25.05",
  extraHomeModules ? [],
}: {
  pkgs,
  config,
  lib,
  ...
}: let
  isLinux = pkgs.stdenv.isLinux;
  isDarwin = pkgs.stdenv.isDarwin;
in {
  config = with lib; {
    programs.zsh.enable = true;
    users.users.cwilliams = mkMerge [
      # Common attrs
      {
        description = "Chris Williams";
        shell = pkgs.zsh;
      }
      (
        if isDarwin then {
          home = "/Users/cwilliams";
        } else {
          # Linux only options
          isNormalUser = true;
          extraGroups =
            ["wheel" "audio"]
              ++ (optionals (config.virtualisation.docker.enable) ["docker"])
              ++ (optionals (config.networking.networkmanager.enable) ["networkmanager"])
              ++ (optionals (config.virtualisation.libvirtd.enable) ["libvirtd"]);
        }
      )
    ];
    home-manager.users.cwilliams = import ./home-manager {
      inherit stateVersion extraHomeModules;
      isPersonalMachine = config.isPersonalMachine;
      isWsl = config.isWsl;
    };
  };
}
