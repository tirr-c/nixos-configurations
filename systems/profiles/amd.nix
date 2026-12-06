{ inputs, ... }:

{
  imports = [
    "${inputs.nixos-hardware}/common/cpu/amd/pstate.nix"
    "${inputs.nixos-hardware}/common/cpu/amd/zenpower.nix"
  ];

  hardware.enableRedistributableFirmware = true;
}
