{ pkgs, lib, ... }: 
{
	programs.zsh = {
		enable = true;
		enableCompletion = true;
		autosuggestion.enable = true;
		syntaxHighlighting.enable = true;
		shellAliases = {
			update = "sudo nixos-rebuild switch --flake /home/v/Documents/nix-config#starkeeper-RFMS";	
			testUpdate = "sudo nixos-rebuild test --flake /home/v/Documents/nix-config#starkeeper-RFMS";
			nix-shell = "nix-shell --run zsh";

			dir = "eza --icons=always --color=always -a";
			ls = "eza --icons=always --color=always -a";
			ll = "eza --icons=always --color=always -la";
			config = "cd /home/v/Documents/nix-config";
			vi = "nix run /home/v/Documents/nixvim";
		};
		history.size = 10000;
		initContent = lib.mkOrder 1500 "eval \"$(starship init zsh)\"";
		#lib.mkOrder 1200 '''eval "$(starship init zsh)"'';


	};
}
