{
  description = "NixOS server configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dotfiles = {
      url = "github:echo-saurav/dotfiles";
      flake = false;
    };


  };

  outputs = { self, nixpkgs, home-manager, dotfiles, ... }: {

    nixosConfigurations.homeserver = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./configuration.nix

        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          # Pass the dotfiles input into home.nix
          home-manager.extraSpecialArgs = { inherit dotfiles; };
          home-manager.backupFileExtension = "backup";
          home-manager.users.saurav = import ./home.nix;
        }

      ];

    };

  };

}

