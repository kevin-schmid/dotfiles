{
  description = "nix-darwin and NixOS systems with a shared Home Manager setup";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nix-darwin.url = "github:nix-darwin/nix-darwin/nix-darwin-26.11";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    home-manager.url = "github:nix-community/home-manager/release-26.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    pi.url = "github:earendil-works/pi/stable";
  };

  outputs =
    {
      self,
      nixpkgs,
      nix-darwin,
      home-manager,
      pi,
    }:
    let
      homeManager = user: platformModule: {
        home-manager.useGlobalPkgs = true;
        home-manager.useUserPackages = true;
        home-manager.users.${user}.imports = [
          ./home
          platformModule
        ];
        home-manager.extraSpecialArgs = { inherit pi; };
      };
    in
    {
      formatter = nixpkgs.lib.genAttrs [
        "aarch64-darwin"
        "x86_64-linux"
      ] (system: nixpkgs.legacyPackages.${system}.nixfmt-tree);

      darwinConfigurations."MAC-HF3F9FNP25" = nix-darwin.lib.darwinSystem {
        specialArgs = { inherit self; };
        modules = [
          ./hosts/work-mac
          home-manager.darwinModules.home-manager
          (homeManager "kevin.schmid" ./home/darwin)
        ];
      };

      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit self; };
        modules = [
          ./hosts/desktop
          home-manager.nixosModules.home-manager
          (homeManager "kf" ./home/linux)
        ];
      };
    };
}
