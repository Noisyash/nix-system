{lib, config, ...}:
{programs.starship = 
{
	enable = true;
	settings = {
		# "$schema" = "https://starship.rs/config-schema.json";
		add_newline = true;
		command_timeout = 500;
		continuation_prompt = "[∙](bright-black) ";
		format = "[╭](fg:orange)$os$sudo$username$hostname[](fg:orange bg:yellow)$directory$git_branch$git_status$c$rust$python$dotnet$java$kotlin$lua[](fg:prev_bg)$fill[ ](bg:text_dark0)$nix_shell$cmd_duration$battery[](fg:prev_bg)
[╰](fg:orange)$character";
		palette = lib.mkForce "gruvbox";
		right_format = "";
		scan_timeout = 30;
	 

		os = {
			disabled = false;
			style = "bg:orange fg:bold text_dark0";
			symbols = {
				NixOS = " ";
			};
		};

		sudo = {
			format = "[$symbol ]($style)";
			symbol = "󰆥";
			style = "bg:orange fg:bold text_dark0";
			allow_windows = false;
			disabled = false;
		};

		username = {
			format = "[$user@]($style)";
			show_always = true;
			style_root = "bg:orange fg:bold text_light3";
			style_user = "bg:orange fg:bold text_dark0";
			disabled = false;
		};


		hostname = {
			disabled = false;
			format = "[$ssh_symbol](bg:orange fg:bold text_dark1)[$hostname]($style)";
			ssh_only = false;
			style = "bg:orange fg:bold text_dark0";
			trim_at = ".";
		};

		directory = {
			disabled = false;
			fish_style_pwd_dir_length = 5;
			format = "[ $path ]($style)[$read_only]($read_only_style)";
			home_symbol = "~";
			read_only = "󰌾";
			read_only_style = "fg:bold text_dark0 bg:yellow";
			repo_root_format = "[$repo_root]($repo_root_style)[$path]($style)[$read_only]($read_only_style) ";
			style = "bg:yellow fg:bold text_dark0";
			truncate_to_repo = true;
			truncation_length = 3;
			truncation_symbol = "…/";
			use_logical_path = true;
			use_os_path_sep = true;
			substitutions = {
				"nix-config" = " ";
				# Here is how you can shorten some long paths by text replacement;
				# similar to mapped_locations in Oh My Posh:;
				"Documents" = "󱔗 ";
				"Downloads" = " ";
				"Music" = " ";
				"Pictures" = " ";
				"Important " = " ";
			};
		};
		
		git_branch = {
			always_show_remote = false;
			format = "[](fg:yellow bg:green)[ $symbol$branch(:$remote_branch)]($style)";
			symbol = " ";
			style = "fg:bold text_dark0 bg:green";
			only_attached = false;
			ignore_branches = [];
			disabled = false;
		};

		git_status = {
			format = "[$all_status$ahead_behind]($style)";
			conflicted = "=";
			ahead = "⇡";
			behind = "⇣";
			diverged = "⇕+$ahead_count-$behind_count";
			up_to_date = "";
			untracked = "?";
			stashed = "$";
			modified = "!";
			staged = "+";
			renamed = "»";
			deleted = "✘";
			style = "fg:text_dark0 bg:green";
		};

		c = {
			format = "[](fg:prev_bg bg:aqua)[ $symbol($version(-$name))]($style)";
			version_format = "v$raw";
			style = "fg:text_dark0 bold bg:aqua";
			symbol = "󰙱";
			disabled = false;
			detect_extensions = [
				"c"
				"h"
			];
			detect_files = [];
			detect_folders = [];
			commands = [
			[
				"cc"
				"--version"
			]
			[
				"gcc"
				"--version"
			]
			[
				"clang"
				"--version"
			]
			];
		};


		dotnet = {
			format = "[](fg:prev_bg bg:aqua)[ $symbol($version)( $tfm )]($style)";
			version_format = "v$raw";
			symbol = "󰙱#";
			style = "fg:bold text_dark0 bg:aqua";
			heuristic = true;
			disabled = false;
			detect_extensions = [
				"csproj"
				"fsproj"
				"xproj"
				"cs"
			];
			detect_files = [
				"global.json"
				"project.json"
				"Directory.Build.props"
				"Directory.Build.targets"
				"Packages.props"
			];
			detect_folders = [];
		};

		java = {
			disabled = false;
			format = "[](fg:prev_bg bg:aqua)[ $symbol($version)]($style)";
			style = "fg:bold text_dark0 bg:aqua";
			symbol = "󰬷";
			version_format = "v$raw";
			detect_extensions = [
				"java"
				"class"
				"jar"
				"gradle"
				"clj"
				"cljc"
			];
			detect_files = [
				"pom.xml"
				"build.gradle.kts"
				"build.sbt"
				".java-version"
				"deps.edn"
				"project.clj"
				"build.boot"
			];
			detect_folders = [];
		};

		kotlin = {
			format = "[](fg:prev_bg bg:aqua)[ $symbol($version)]($style)";
			version_format = "v$raw";
			symbol = "󱈙";
			style = "fg:bold text_dark0 bg:aqua";
			kotlin_binary = "kotlin";
			disabled = false;
			detect_extensions = [
				"kt"
				"kts"
			];
			detect_files = [];
			detect_folders = [];
		};

		lua = {
			format = "[](fg:prev_bg bg:aqua)[ $symbol($version)]($style)";
			version_format = "v$raw";
			symbol = "󰢱";
			style = "fg:bold text_dark0 bg:aqua";
			lua_binary = "lua";
			disabled = false;
			detect_extensions = ["lua"];
			detect_files = [".lua-version"];
			detect_folders = ["lua"];
		};

		python = {
			format = "[](fg:prev_bg bg:aqua)[ $symbol$pyenv_prefix($version )(($virtualenv) )]($style)";
			python_binary = [
				"python"
				"python3"
				"python2"
			];
			pyenv_prefix = "pyenv ";
			pyenv_version_name = true;
			style = "fg:bold text_dark0 bg:aqua";
			symbol = "󰌠";
			version_format = "v$raw";
			disabled = false;
			detect_extensions = ["py"];
			detect_files = [
				"requirements.txt"
				".python-version"
				"pyproject.toml"
				"Pipfile"
				"tox.ini"
				"setup.py"
				"__init__.py"
				];
			detect_folders = [];
		};

		rust = {
			format = "[](fg:prev_bg bg:aqua)[ $symbol($version)]($style)";
			version_format = "v$raw";
			symbol = "󱘗";
			style = "fg:bold text_dark0 bg:aqua";
			disabled = false;
			detect_extensions = ["rs"];
			detect_files = ["Cargo.toml"];
			detect_folders = [];
		};

		fill = {
			symbol = " ";
		};

		nix_shell = {
			format = "[](fg:blue)[$symbol$state( ($name)) ]($style)";
			disabled = false;
			impure_msg = "[impure](bg:blue fg:bold text_dark0)";
			pure_msg = "[pure](bg:blue fg:bold text_dark0)";
			style = "bg:blue fg:bold text_dark0";
			symbol = " ";
		};
			
		cmd_duration = {
			min_time = 2000;
			format = "[](fg:purple bg:prev_bg)[ $duration]($style)";
			style = "fg:bold text_dark0 bg:purple";
			show_milliseconds = false;
			disabled = false;
			show_notifications = false;
		};

		battery = {
			display = [
			{
				threshold = 30;
				style = "fg:bold text_dark0 bg:red";
			}];
			format = "[](fg:red bg:prev_bg)[$percentage]($style)";
			full_symbol = " ";
			charging_symbol = " ";
			discharging_symbol = " ";
			unknown_symbol = " ";
			empty_symbol = " ";
		};

		character = {
			format = "$symbol ";
			vicmd_symbol = "[❮](bold green) ";
			disabled = false;
			success_symbol = "[❯](bold green) ";
			error_symbol = "[❯](bold red) ";
		};
	
		palettes.gruvbox = {
			text_dark0 = "#"+config.lib.stylix.colors.base00; #----
			text_dark1 = "#"+config.lib.stylix.colors.base01; #---
			text_dark2 = "#"+config.lib.stylix.colors.base02; #--
			text_dark3 = "#"+config.lib.stylix.colors.base03; #-
			text_light0 = "#"+config.lib.stylix.colors.base04; #+
			text_light1 = "#"+config.lib.stylix.colors.base05; #++
			text_light2 = "#"+config.lib.stylix.colors.base06; #+++
			text_light3 = "#"+config.lib.stylix.colors.base07; #++++
			red = "#"+config.lib.stylix.colors.base08; #red
			orange = "#"+config.lib.stylix.colors.base09; #orange
			yellow = "#"+config.lib.stylix.colors.base0A; #yellow
			green = "#"+config.lib.stylix.colors.base0B; #green
			aqua = "#"+config.lib.stylix.colors.base0C; #aqua
			blue = "#"+config.lib.stylix.colors.base0D; #blue
			purple = "#"+config.lib.stylix.colors.base0E; #purple
			brown = "#"+config.lib.stylix.colors.base0F; #brown
		
		};
	};
};
}
