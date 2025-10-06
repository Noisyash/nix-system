{
	description = "V's NixOS configuration";

	inputs = {
    		# Nixpkgs
		nixpkgs.url = "github:nixos/nixpkgs/nixos-25.05";
	
		nixvim = {
			url = "github:nix-community/nixvim/nixos-25.05";
			inputs.nixpkgs.follows = "nixpkgs";
		};

    		# Home manager
    		home-manager.url = "github:nix-community/home-manager/release-25.05";
    		home-manager.inputs.nixpkgs.follows = "nixpkgs";
  	};
  	outputs = {
  		self,
		nixpkgs,
		home-manager,
		nixvim,
		...
	} @ inputs: let
	inherit (self) outputs;
	in {
		# NixOS configuration entrypoint
		# Available through 'nixos-rebuild --flake .#your-hostname'
		nixosConfigurations = {

			starkeeper-RFMS = nixpkgs.lib.nixosSystem {
        			specialArgs = {inherit inputs outputs;};
        			# > Our main nixos configuration file <
        			modules = [./nixos/configuration.nix];
      			};
    		};
  	};
}
