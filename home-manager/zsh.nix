{ pkgs, lib, ... }: 
{
	programs.zsh = {
		enable = true;
		enableCompletion = true;
		autosuggestion.enable = true;
		syntaxHighlighting.enable = true;

		shellAliases = {
			ll = "ls -l";
			update = "sudo nixos-rebuild switch --flake /home/v/Documents/nix-config#starkeeper-RFMS";
		
			testUpdate = "sudo nixos-rebuild test --flake /home/v/Documents/nix-config#starkeeper-RFMS";
		};
		history.size = 10000;
		initContent = lib.mkOrder 1500 "eval \"$(starship init zsh)\"";
		#lib.mkOrder 1200 '''eval "$(starship init zsh)"'';


	};
}
