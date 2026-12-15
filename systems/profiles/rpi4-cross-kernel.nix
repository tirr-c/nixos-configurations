{ config, inputs, ... }:

let
  pkgsCross = import inputs.nixpkgs {
    localSystem = "x86_64-linux";
    hostSystem = "x86_64-linux";
    crossSystem = config.nixpkgs.hostPlatform;
  };

  kernel = pkgsCross.callPackage "${inputs.nixos-hardware}/raspberry-pi/common/kernel.nix" {
    rpiVersion = 4;
  };
in

{
  imports = [
    inputs.nixos-hardware.nixosModules.raspberry-pi-4
  ];

  boot.kernelPackages = pkgsCross.linuxPackagesFor kernel;
}
