{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs?ref=nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs?ref=nixos-unstable-small";
    home-manager = {
      url = "github:nix-community/home-manager?ref=release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    fenix = {
      url = "github:nix-community/fenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    agenix-rekey = {
      url = "github:oddlama/agenix-rekey";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-hardware = {
      url = "github:NixOS/nixos-hardware/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    misskey = {
      url = "github:tirr-c/misskey?ref=develop";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    frostracker = {
      url = "git+https://github.com/ektnzpt1080/frosthaven-tracker.git";
      flake = false;
    };
  };

  outputs = inputs@{ self, nixpkgs, agenix-rekey, ... }:
    let
      overlays = import ./overlays inputs;

      specialArgs = {
        inherit inputs;
      };

      nixosConfigurations = {
        chihiro = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          inherit specialArgs;

          modules = [
            ./systems/chihiro
          ];
        };

        herta = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          inherit specialArgs;

          modules = [
            ./systems/herta
          ];
        };

        himari = nixpkgs.lib.nixosSystem {
          system = "aarch64-linux";
          inherit specialArgs;

          modules = [
            ./systems/himari
          ];
        };

        perlica = nixpkgs.lib.nixosSystem {
          system = "aarch64-linux";
          inherit specialArgs;

          modules = [
            ./systems/perlica
          ];
        };

        plachta = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          inherit specialArgs;

          modules = [
            ./systems/plachta
          ];
        };

        sophie = nixpkgs.lib.nixosSystem {
          system = "aarch64-linux";
          inherit specialArgs;

          modules = [
            ./systems/sophie
          ];
        };

        xaihi = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          inherit specialArgs;

          modules = [
            ./systems/xaihi
          ];
        };

        yvonne = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          inherit specialArgs;

          modules = [
            ./systems/yvonne
          ];
        };
      };
    in

    {
      inherit nixosConfigurations overlays;

      agenix-rekey = agenix-rekey.configure {
        userFlake = self;
        nixosConfigurations = self.nixosConfigurations;
        agePackage = p: p.age;
      };
    };
}
