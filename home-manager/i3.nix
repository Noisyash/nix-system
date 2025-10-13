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
			bars = [{
				



				colors = {
					background = "#000000";
					statusline = "#ffffff";
					seperator = "#666666";
					focusedWorkspace = "#4c7899 #285577 #ffffff";
					activeWorkspace = "#333333 #222222 #ffffff";
					inactiveWorkspace = "#333333 #222222 #888888";
					urgentWorkspace = "#2f343a #900000 #ffffff";
					bindingMode = "#2f343a #900000 #ffffff";
				};
			}];
		};
	};

	programs.i3blocks = {
		enable = true;
		package = pkgs.i3blocks;
		bars = {
			bottom = {
				time = {
					command = "date +%r";
					interval = 1;
				};
				# Make sure this block comes after the time block
				date = lib.hm.dag.entryAfter [ "time" ] {
					command = "date +%d";
					interval = 5;
				};
				
				# And this block after the example block
				example = lib.hm.dag.entryAfter [ "date" ] {
					command = "echo hi $(date +%s)";
					interval = 3;
				};
			};
		};
	};
}
