{ pkgs, ... }: 
{
	programs.zsh = {
		enable = true;
		enableCompletion = true;
		autosuggestion.enable = true;
		syntaxHighlighting.enable = true;

		shellAliases = {
			ll = "ls -l";
			update = "sudo nixos-rebuild switch --flake /home/v/Documents/nix-config#starkeeper-RFMS";
		};
		history.size = 10000;
	};
}

