{ pkgs, lib, ... }:
{
	services.picom = {
		enable = true;
	};
	xsession.windowManager.i3 = {
		enable = true;
		package = pkgs.i3-gaps;
		config = {
			modifier = "Mod4";
			
			fonts = lib.mkForce {
				names = [ "FiraCode Nerd Font Mono" ];
				style = "monospace";
				size = 10.0;
			};

			terminal = "kitty";
			#keybindings = let modifier = "Mod4";	
			#in lib.mkDefault {
			#	"${modifier}+q" = "kill";
			#};
			bars = [{
				fonts = {
					names = [ "FiraCode Nerd Font Mono" ];
					style = "monospace";
					size = 11.0;
				};
				mode = "dock";
				hiddenState = "hide";
				statusCommand = "${pkgs.i3blocks}/bin/i3blocks";
				command = "${pkgs.i3}/bin/i3bar -t";
				position = "bottom";
				workspaceButtons = true;
				workspaceNumbers = true;
				trayOutput = "primary";
				colors = {
					background = "#00000000";
					statusline = "#ffffff";
					separator = "#666666";
					focusedWorkspace = {
						border = "#4c7899";
						background = "#285577";
						text = "#ffffff";
					};
					activeWorkspace = {
						border = "#333333"; 
						background = "#222222"; 
						text = "#ffffff";
					};
					inactiveWorkspace = {
						border = "#333333"; 
						background = "#222222"; 
						text = "#888888";
					};
					urgentWorkspace = {
						border = "#2f343a"; 
						background = "#900000";
						text = "#ffffff";
					};
					bindingMode = {
						border = "#2f343a"; 
						background = "#900000"; 
						text = "#ffffff";
					};
				};
			}];

			gaps = {
				inner = 5;
				outer = 5;
			};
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
