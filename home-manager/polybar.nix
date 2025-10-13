{config, lib, ...}:
{
	services.polybar = {
		enable = true;
		script = "polybar bar &amp;";
		config = {
			"colors" = {
				background = "#282A2E";
				background-alt = "#373B41";
				foreground = "#C5C8C6";
				primary = "#F0C674";
				secondary = "#8ABEB7";
				alert = "#A54242";
				disabled = "#707880";
				
				color0 = "#" + config.lib.stylix.colors.base00; # ----
				color1 = "#" + config.lib.stylix.colors.base01; # ---
				color2 = "#" + config.lib.stylix.colors.base02; # --
				color3 = "#" + config.lib.stylix.colors.base03; # -
				color4 = "#" + config.lib.stylix.colors.base04; # +
				color5 = "#" + config.lib.stylix.colors.base05; # ++
				color6 = "#" + config.lib.stylix.colors.base06; # +++
				color7 = "#" + config.lib.stylix.colors.base07; # ++++
				color8 = "#" + config.lib.stylix.colors.base08; # red
				color9 = "#" + config.lib.stylix.colors.base09; # orange
				color10 = "#" + config.lib.stylix.colors.base0A; # yellow
				color11 = "#" + config.lib.stylix.colors.base0B; # green
				color12 = "#" + config.lib.stylix.colors.base0C; # aqua
				color13 = "#" + config.lib.stylix.colors.base0D; # blue
				color14 = "#" + config.lib.stylix.colors.base0E; # purple
				color15 = "#" + config.lib.stylix.colors.base0F; # brown
			};
			"bar/example" = {
				width = "100%";
				height = "24pt";
				radius = 0;

				background = "#00000000";
				foreground = "\${colors.color7}";
				
				line-size = "3pt";
				border-size = "2pt";
				border-color = "#00000000";

				padding-left = 0;
				padding-right = 1;

				module-margin = 1;

				seperator = "|";
				seperator-foreground = "\${colors.disabled}";

				 font-0 = "Fira Code Nerd Font Mono:style=Medium:size=12;2"; 
				modules-left = "xworkspaces xwindow";
				modules-right = "filesystem pulseaudio xkeyboard memory cpu wlan eth date";

				cursor-click = "pointer";
				cursor-scroll = "ns-resize";

				enable-ipc = true;
			};

			"module/xworkspaces" = {
				type = "internal/xworkspaces";
				label-active = "%name%";
				label-active-background = "\${colors.background-alt}";
				label-active-underline = "\${colors.primary}";
				label-active-padding = 1;

				label-occupied = "%name%";
				label-occupied-padding = 1;

				label-urgent = "%name%";
				label-urgent-background = "\${colors.alert}";
				label-urgent-padding = 1;

				label-empty = "%name%";
				label-empty-foreground = "\${colors.disabled}";
				label-empty-padding = 1;
			};

			"module/xwindow" = {
				type = "internal/xwindow";
				label = "%title:0:60:...%";
			};

			"module/filesystem" = {
				type = "internal/fs";
				interval = 25;

				mount-0 = "/";

				label-mounted = "%{F#F0C674}%mountpoint%%{F-} %percentage_used%%";

				label-unmounted = "%mountpoint% not mounted";
				label-unmounted-foreground = "\${colors.disabled}";
			};

			"module/pulseaudio" = {
				type = "internal/pulseaudio";

				format-volume-prefix = "VOL ";
				format-volume-prefix-foreground = "\${colors.primary}";
				format-volume = "<label-volume>";

				label-volume = "%percentage%%";

				label-muted = "muted";
				label-muted-foreground = "\${colors.disabled}";
			};

			"module/xkeyboard" = {
				type = "internal/xkeyboard";
				blacklist-0 = "num lock";

				label-layout = "%layout%";
				label-layout-foreground = "\${colors.primary}";

				label-indicator-padding = 2;
				label-indicator-margin = 1;
				label-indicator-foreground = "\${colors.background}";
				label-indicator-background = "\${colors.secondary}";
			};

			"module/memory" = {
				type = "internal/memory";
				interval = 2;
				format-prefix = "RAM ";
				format-prefix-foreground = "\${colors.primary}";
				label = "%percentage_used:2%%";
			};

			"module/cpu" = {
				type = "internal/cpu";
				interval = 2;
				format-prefix = "CPU ";
				format-prefix-foreground = "\${colors.primary}";
				label = "%percentage:2%%";
			};

			"network-base" = {
				type = "internal/network";
				interval = 5;
				format-connected = "<label-connected>";
				format-disconnected = "<label-disconnected>";
				label-disconnected = "%{F#F0C674}%ifname%%{F#707880} disconnected";
			};

			"module/wlan" = {
				"inherit" = "network-base";
				interface-type = "wireless";
				label-connected = "%{F#F0C674}%ifname%%{F-} %essid% %local_ip%";
			};

			"module/eth" = {
				"inherit" = "network-base";
				interface-type = "wired";
				label-connected = "%{F#F0C674}%ifname%%{F-} %local_ip%";
			};

			"module/date" = {
				type = "internal/date";
				interval = 1;

				date = "%H:%M";
				date-alt = "%Y-%m-%d %H:%M:%S";

				label = "%date%";
				label-foreground = "\${colors.primary}";
			};

			"settings" = {
				screenchange-reload = true;
				pseudo-transparency = true;
			};

		};
	};
}
