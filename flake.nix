{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-old.url = "github:nixos/nixpkgs/nixos-21.11";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    import-tree.url = "github:vic/import-tree";

    maccel = {
      url = "github:chrisheib/maccel/fix/nixos-kernel-module-install";
    };

    helium = {
      url = "github:AlvaroParker/helium-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };

    nvf = {
      url = "github:NotAShelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    catppuccin = {
      url = "github:catppuccin/nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia/cachix";
    };

  };

  outputs = inputs@{ nixpkgs, home-manager, ... }:

  let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};

    # A real derivation, so assets/scripts live in a store path that can be
    # tracked as a dependency/rooted by the Home Manager generation.
    assetsPackage = pkgs.stdenv.mkDerivation {
      name = "leon-assets";
      assetsSrc = ./assets;
      scriptsSrc = ./scripts;
      dontUnpack = true;
      installPhase = ''
        mkdir -p $out
        cp -r $assetsSrc/. $out/
        mkdir -p $out/scripts
        cp -r $scriptsSrc/. $out/scripts/
      '';
      dontFixup = true;
    };
  in
  {
    nixosConfigurations."The-Silly-Machine" = nixpkgs.lib.nixosSystem {
      inherit system;

      specialArgs = {
        inherit inputs;
      };

      modules = [
        ./configuration.nix


          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;

            home-manager.extraSpecialArgs = {
              inherit inputs;
              pkgs-old = inputs.nixpkgs-old.legacyPackages.${system};
              spicePkgs = inputs.spicetify-nix.legacyPackages.${system};

              assets = {
                package = assetsPackage;
                wallpaper = "${assetsPackage}/wallpapers/default-wallpaper.png";
                wallpaper-dir = "${assetsPackage}/wallpapers";
                profile-picture = "${assetsPackage}/profile-picture.png";
                configFiles = ./configFiles;
              };

              scripts = "${assetsPackage}/scripts";

            };

            home-manager.sharedModules = [
              inputs.catppuccin.homeModules.catppuccin
            ];

            home-manager.users.leon = import ./home.nix;
          }
      ];
    }; 
  };
}
