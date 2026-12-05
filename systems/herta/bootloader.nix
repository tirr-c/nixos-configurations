{ config, pkgs, ... }:

let
  sbctl = config.boot.loader.limine.secureBoot.sbctl;
in

{
  boot.loader.efi.canTouchEfiVariables = true;

  boot.loader.limine = {
    enable = true;
    efiSupport = true;
    biosSupport = false;
    efiInstallAsRemovable = false;

    secureBoot.enable = true;

    resolution = "3840x2160x32";

    additionalFiles = {
      "efi/memtest86/memtest86.efi" = "${pkgs.memtest86-efi}/BOOTX64.efi";
    };

    extraEntries = ''
/Windows
  protocol: efi
  path: uuid(b4411b06-2a9e-49fb-9db5-d56836185676):/EFI/Microsoft/Boot/bootmgfw.efi

/memtest86
  protocol: chainload
  path: boot():///efi/memtest86/memtest86.efi
'';
  };

  boot.loader.timeout = 10;

  environment.systemPackages = [
    sbctl
  ];
}
