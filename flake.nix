{
  description = "A simple NixOS flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixvim = {
      url = "path:/etc/nixos/nixvim-config";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    doi2bib = {
      url = "github:mseri/doi2bib";
    };
    affinity-nix.url = "github:mrshmllow/affinity-nix";
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # mangobar = {
    #   url = "github:mangowm/mangobar";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      nixvim,
      doi2bib,
      affinity-nix,
      ...
    }@inputs:
    {
      nixosConfigurations.Theseus = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          # import host specific config
          ./hosts/Theseus/configuration.nix
          home-manager.nixosModules.home-manager

          # import modules
          ./modules/bash.nix
          ./modules/battery.nix
          ./modules/boot.nix
          ./modules/mango.nix
          ./modules/package_overrides.nix
          ./modules/packages.nix
          ./modules/vpn.nix
          ./modules/keyboard.nix
          ./modules/qutebrowser.nix
          ./modules/fonts.nix
          ./modules/sops.nix
          ./modules/yazi.nix
        ];
      };
      nixosConfigurations.Athenai = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          # import host specific config
          ./hosts/Athenai/configuration.nix
          home-manager.nixosModules.home-manager

          # import modules
          ./modules/bash.nix
          ./modules/boot.nix
          ./modules/package_overrides.nix
          ./modules/packages.nix
          ./modules/vpn.nix
          ./modules/nvidia.nix
          ./modules/keyboard.nix
          ./modules/qutebrowser.nix
          ./modules/mango.nix
          ./modules/fonts.nix
          # ./modules/obs.nix
          ./modules/sops.nix
          ./modules/yazi.nix
          # ./modules/wifi_relay.nix
          # ./modules/ollama.nix
          ./modules/moonshine.nix
        ];
      };
      nixosConfigurations.Varka = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/Varka/configuration.nix
          ./modules/sops.nix
          ./modules/yazi.nix
          ./modules/bash.nix
        ];

      };

    };
}
