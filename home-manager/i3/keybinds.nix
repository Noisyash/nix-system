{ pkgs, config, lib, ...}:
{
	xsession.windowManager.i3.config = {
		keybindings = let 
		modifier = config.xsession.windowManager.i3.config.modifier;
		in {
			"${modifier}+1" = "workspace number 1";
			"${modifier}+2" = "workspace number 2";
			"${modifier}+3" = "workspace number 3";
			"${modifier}+4" = "workspace number 4";
			"${modifier}+5" = "workspace number 5";
			"${modifier}+6" = "workspace number 6";
			"${modifier}+7" = "workspace number 7";
			"${modifier}+8" = "workspace number 8";
			"${modifier}+9" = "workspace number 9";
			"${modifier}+0" = "workspace number 10";
			"${modifier}+Down" = "focus down";
			"${modifier}+Left" = "focus left";
			"${modifier}+Return" = "exec ${config.xsession.windowManager.i3.config.terminal}";
			"${modifier}+Right" = "focus right";
			"${modifier}+Shift+1" = "move container to workspace number 1";
			"${modifier}+Shift+2" = "move container to workspace number 2";
			"${modifier}+Shift+3" = "move container to workspace number 3";
			"${modifier}+Shift+4" = "move container to workspace number 4";
			"${modifier}+Shift+5" = "move container to workspace number 5";
			"${modifier}+Shift+6" = "move container to workspace number 6";
			"${modifier}+Shift+7" = "move container to workspace number 7";
			"${modifier}+Shift+8" = "move container to workspace number 8";
			"${modifier}+Shift+9" = "move container to workspace number 9";
			"${modifier}+Shift+0" = "move container to workspace number 10";
			"${modifier}+Shift+Down" = "move down";
			"${modifier}+Shift+Left" = "move left";
			"${modifier}+Shift+Right" = "move right";
			"${modifier}+Shift+Up" = "move up";
			"${modifier}+Shift+c" = "reload";
			"${modifier}+Shift+e" = "exec i3-nagbar -t warning -m 'Do you want to exit i3?' -b 'Yes' 'i3-msg exit'";
			"${modifier}+q" = "kill";
			"${modifier}+Shift+r" = "restart";
			"${modifier}+Shift+space" = "floating toggle";
			"${modifier}+Up" = "focus up";
			"${modifier}+a" = "focus parent";
			"${modifier}+d" = "exec /nix/store/w5098ljf9czjfny88nyhcw2jadqrs6dy-dmenu-5.3/bin/dmenu_run";
			"${modifier}+e" = "layout toggle split";
			"${modifier}+f" = "fullscreen toggle";
			"${modifier}+h" = "split h";
			"${modifier}+minus" = "scratchpad show";
			"${modifier}+Shift+minus" = "move scratchpad";
			"${modifier}+r mode" = "resize";
			"${modifier}+s" = "layout stacking";
			"${modifier}+space" = "focus mode_toggle";
			"${modifier}+v" = "split v";
			"${modifier}+w" = "layout tabbed";
			 "XF86MonBrightnessDown" = "exec --no-startup-id brightnessctl -q set 5%-";
			"XF86MonBrightnessUp" = "exec --no-startup-id brightnessctl -q set 5%+";
			"XF86AudioRaiseVolume" = "exec amixer -q sset Master,0 1+ unmute";
			"XF86AudioLowerVolume" = "exec amixer -q sset Master,0 1- unmute";
			"XF86AudioMute" = "exec amixer -q sset Master,0 toggle";
			"Print" = "exec NOW=$(date +%d-%b-%Y_%H-%M-%S) && maim --format png --select > ~/screenshots/screenshot_$NOW.png && xclip -selection clip -t image/png ~/screenshots/screenshot_$NOW.png";
		};
	};
}
