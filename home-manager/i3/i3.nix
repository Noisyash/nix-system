{ pkgs, config, cfg, lib, ... }:
{
	imports = [
	./keybinds.nix
	];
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
			defaultWorkspace = "1";
			window = {
				border = 2;
				titlebar = false;
			};
			colors = let colors = config.lib.stylix.colors; in lib.mkForce {
				background = "#${colors.base00}";
				focused = {
					border = "#${colors.base0D}";
					background = "#${colors.base00}";
					text = "#${colors.base05}";
					indicator = "#${colors.base0C}";
					childBorder = "#${colors.base0D}";
				};
				focusedInactive = {
					border = "#${colors.base03}";
					background = "#${colors.base00}";
					text = "#${colors.base05}";
					indicator = "#${colors.base02}";
					childBorder = "#${colors.base03}";
				};
				unfocused = {
					border = "#${colors.base03}";
					background = "#${colors.base00}";
					text = "#${colors.base05}";
					indicator = "#${colors.base0B}";
					childBorder = "#${colors.base03}";
				};
				urgent = {
					border = "#${colors.base08}";
					background = "#${colors.base00}";
					text = "#${colors.base05}";
					indicator = "#${colors.base0B}";
					childBorder = "#${colors.base08}";
				};
				placeholder = {
					border = "#${colors.base03}";
					background = "#${colors.base00}";
					text = "#${colors.base05}";
					indicator = "#${colors.base0B}";
					childBorder = "#${colors.base03}";
				};
			};
			
			terminal = "kitty";
			
			modes = {
				"resize"= {
					Down = "resize grow height 10 px or 10 ppt";
					Escape = "mode default";
					Left = "resize shrink width 10 px or 10 ppt";
					Return = "mode default";
					Right = "resize grow width 10 px or 10 ppt";
					Up = "resize shrink height 10px or 10 ppt";
				};
			};

			startup = [
			{command = "nm-applet";}
			];

			bars = [{
				fonts = {
					names = [ "FiraCode Nerd Font Mono" ];
					style = "monospace";
					size = 11.0;
				};
				mode = "dock";
				hiddenState = "hide";
				#statusCommand = "${pkgs.i3blocks}/bin/i3blocks -c /home/v/.config/i3blocks/bottom";
				statusCommand = "${pkgs.i3status}/bin/i3status";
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
				outer = 2;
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
