{
  description = "My nixos flake.";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    stylix = {
      url = "github:danth/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    nur.url = "github:nix-community/NUR";
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
    nvf.url = "github:notashelf/nvf";
    playit.url = "github:pedorich-n/playit-nixos-module";
    nix-minecraft.url = "github:Infinidoge/nix-minecraft";
    prismlauncher.url = "github:PrismLauncher/PrismLauncher";
    admp.url = "github:ar-tur-o/admp";
    agenix.url = "github:ryantm/agenix";

    disko.url = "github:nix-community/disko";
  };

  outputs = {self, ...} @ inputs: let
    systems = [
      "x86_64-linux" # 64 bit x86
    ];
    forAllSystems = inputs.nixpkgs.lib.genAttrs systems;
  in {
    formatter = forAllSystems (system: inputs.nixpkgs.legacyPackages.${system}.alejandra);

    nixosConfigurations = let
      mkHosts = import ./lib/mkHosts.nix {inherit self inputs;};
      hosts = import ./meta/hosts.nix;
    in
      mkHosts hosts;
  };
}
