{lib, ...}: {
  imports = [];

  boot.initrd.availableKernelModules = ["ata_piix" "ohci_pci" "ehci_pci" "ahci" "sd_mod" "sr_mod"];
  boot.initrd.kernelModules = [];
  boot.kernelModules = [];
  boot.extraModulePackages = [];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  virtualisation.virtualbox.guest = {
    enable = true;
    dragAndDrop = true;
  };

  # virtualisation.vmVariant = {
  #   # following configuration is added only when building VM with build-vm
  #   virtualisation = {
  #     memorySize = 2048; # Use 2048MiB memory.
  #     cores = 3;
  #     graphics = false;
  #   };
  # };

  services.openssh = {
    enable = true;
    settings.PasswordAuthentication = true;
  };

  # Since this is just a VM, it doesn't matter yet
  fileSystems."/" = {
    device = "/dev/disk/by-uuid/261456ee-8920-4221-9989-790a7eb4ac30";
    fsType = "ext4";
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/EB66-36AC";
    fsType = "vfat";
    options = ["fmask=0077" "dmask=0077"];
  };
  swapDevices = [
    {device = "/dev/disk/by-uuid/0b079a59-2dd1-48a9-b802-2cc34c75a183";}
  ];

  networking.useDHCP = lib.mkDefault true;
  networking.interfaces.enp0s3.useDHCP = true;
  networking.firewall.allowedTCPPorts = [22];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

  system.stateVersion = "25.05";
}
