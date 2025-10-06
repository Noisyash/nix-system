{ pkgs, lib, ... }:
{
	xsession.windowManager.i3 = {
		enable = true;
		package = pkgs.i3-gaps;
		config = {
			modifier = "Mod4";
			gaps = {
				inner = 10;
				outer = 5;
			};

			terminal = "kitty";
			#keybindings = let modifier = "Mod4";	
			#in lib.mkDefault {
			#	"${modifier}+q" = "kill";
			#};
		};
	};	
}
