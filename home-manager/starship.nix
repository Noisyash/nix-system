{
programs.starship = {
	enable = true;
	settings = {
		# "$schema" = "https://starship.rs/config-schema.json";
		add_newline = true;
		command_timeout = 500;
		continuation_prompt = "[∙](bright-black) ";
		#format = "[](0x9A348E)$username$hostname$localip$shlvl$singularity$kubernetes[](fg:0x9A348E bg:0xDA627D)$directory$vcsh[](fg:0xDA627D bg:0xFCA17D)$git_branch$git_commit$git_state$git_metrics$git_status$hg_branch[](fg:0x86BBD8 bg:0x06969A)$docker_context$package$buf[](fg:0xFCA17D bg:0x86BBD8)$c$cmake$cobol$container$daml$dart$deno$dotnet$elixir$elm$erlang$golang$haskell$helm$java$julia$kotlin$lua$nim$nodejs$ocaml$perl$php$pulumi$purescript$python$rlang$red$ruby$rust$scala$swift$terraform$vlang$vagrant$zig$nix_shell$conda$spack$memory_usage$aws$gcloud$openstack$azure$env_var$crystal$custom$sudo$cmd_duration$line_break$jobs$battery[](fg:0x06969A bg:0x33658A)$time$status$shell$character";
		format = "[╭](fg:orange)$battery$os$nix_shell$sudo$username$hostname[](fg:orange bg:yellow)$directory[](fg:yellow bg:green)$git_branch$git_status[](fg:green bg:aqua)$c$rust$python$conda$dotnet$java$kotlin$lua[](fg:aqua bg:blue)[](fg:blue)
[╰](fg:orange)$character";
		palette = "gruvbox";
		right_format = "";
		scan_timeout = 30;
	        
		os = {
			disabled = false;
			style = "bg:orange fg:bold text0";
			symbols = {
				NixOS = " ";
			};
		};

		nix_shell = {
          		format = "[$symbol$state( ($name))]($style) ";
          		disabled = false;
          		impure_msg = "[impure](bg:red fg:bold text0)";
          		pure_msg = "[pure](bg:red fg:bold text0)";
          		style = "fg:bold text0 bg:red";
          		symbol = " ";
        	};
		
        	username = {
			format = "[$user@]($style)";
			show_always = true;
			style_root = "bg:orange fg:bold text_light0";
			style_user = "bg:orange fg:bold text0";
			disabled = false;
		};


        	hostname = {
			disabled = false;
			format = "[$ssh_symbol](bg:orange fg:bold text1)[$hostname]($style)";
			ssh_only = false;
			style = "bg:orange fg:bold text0";
			trim_at = ".";
		};

		directory = {
			disabled = false;
			fish_style_pwd_dir_length = 5;
			format = "[ $path ]($style)[$read_only]($read_only_style)";
			home_symbol = "~";
			read_only = "󰌾";
			read_only_style = "fg:bold text0 bg:yellow";
			repo_root_format = "[$repo_root]($repo_root_style)[$path]($style)[$read_only]($read_only_style) ";
			style = "bg:yellow fg:bold text0";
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
			format = "[ $symbol$branch(:$remote_branch)]($style)";
			symbol = " ";
			style = "fg:bold text0 bg:green";
			only_attached = false;
			ignore_branches = [];
			disabled = false;
		};

		git_status = {
			format = "[:$all_status$ahead_behind]($style)";
			conflicted = "=";
			ahead = "⇡";
			behind = "⇣";
			diverged = "⇕";
			up_to_date = "";
			untracked = "?";
			stashed = "$";
			modified = "!";
			staged = "[+";
			renamed = "»";
			deleted = "✘";
			style = "fg:text0 bg:green";
		};

		c = {
			format = "[$symbol($version(-$name) )]($style)";
			version_format = "v$raw";
			style = "fg:text0 bold bg:aqua";
			symbol = " 󰙱 ";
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

		conda = {
			truncation_length = 1;
			format = "[$symbol$environment]($style) ";
			symbol = "  ";
			style = "fg:bold text0 bg:aqua";
			ignore_base = true;
			disabled = false;
		};

		dotnet = {
			format = "[$symbol($version)( $tfm )]($style)";
			version_format = "v$raw";
			symbol = " 󰙱# ";
			style = "fg:bold text0 bg:aqua";
			heuristic = true;
			disabled = false;
			detect_extensions = [
				"csproj"
				"fsproj"
				"xproj"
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
          		format = "[$symbol($version)]($style)";
          		style = "fg:bold text0 bg:aqua";
          		symbol = " 󰬷 ";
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
          		format = "[$symbol($version)]($style)";
          		version_format = "v$raw";
          		symbol = " 󱈙 ";
          		style = "fg:bold text0 bg:aqua";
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
          		format = "[$symbol($version)]($style)";
          		version_format = "v$raw";
          		symbol = " 󰢱 ";
          		style = "fg:bold text0 bg:aqua";
          		lua_binary = "lua";
          		disabled = false;
          		detect_extensions = ["lua"];
          		detect_files = [".lua-version"];
          		detect_folders = ["lua"];
        	};

        	python = {
          		format = "[$symbol$pyenv_prefix($version )(($virtualenv) )]($style)";
          		python_binary = [
            			"python"
            			"python3"
            			"python2"
          		];
          		pyenv_prefix = "pyenv ";
          		pyenv_version_name = true;
          		style = "fg:bold text0 bg:aqua";
          		symbol = " 󰌠 ";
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
          		format = "[$symbol($version)]($style)";
          		version_format = "v$raw";
          		symbol = " 󱘗 ";
          		style = "fg:bold text0 bg:aqua";
          		disabled = false;
          		detect_extensions = ["rs"];
          		detect_files = ["Cargo.toml"];
          		detect_folders = [];
        	};

        	sudo = {
          		format = "[$symbol]($style)";
          		symbol = "󰆥 ";
          		style = "bg:orange fg:bold text0";
          		allow_windows = false;
          		disabled = false;
        	};
		
        	time = {
          		format = "[$symbol $time]($style) ";
          		style = "bold yellow bg:0x33658A";
          		use_12hr = false;
          		disabled = false;
          		utc_time_offset = "local";
          		# time_format = "%R"; # Hour:Minute Format;
          		time_format = "%T"; # Hour:Minute:Seconds Format;
          		time_range = "-";
        	};	
	
        cmd_duration = {
		min_time = 2000;
		format = "⏱ [$duration]($style) ";
		style = "yellow bold";
		show_milliseconds = false;
		disabled = false;
		show_notifications = false;
	};

        character = {
		format = "$symbol ";
		vicmd_symbol = "[❮](bold green) ";
		disabled = false;
		success_symbol = "[❯](bold green) ";
		error_symbol = "[❯](bold red) ";
	};
	
	palettes.gruvbox = {
		red = "#cc241d";
		red_light = "#fb4934";
		orange = "#d65d0e";
		orange_light = "fe8019";
		green = "#98971a";
		green_light = "#b8bb26";
		yellow = "#d79921";
		yellow_light = "fabd2f";
		blue = "#458588";
		blue_light = "83a598";
		purple = "#b16286";
		purple_light = "#d3869b";
		aqua = "#689d6a";
		aqua_light = "#8ec07c";
		text0 = "#282828";
		text0_h = "#1d2021";
		text0_s = "#32302f";
		text1 = "3c3836";
		text2 = "#504945";
		text3 = "#665c54";
		text4 = "#7c6f64";
		gray = "#928374";
		gray_light = "#a89984";
		text_light0 = "#fbf1c7";
		text_light1 = "#ebdbb2";
		text_light2 = "#d5c4a1";
		text_light3 = "#bdae93";
		text_light4 = "#a89984";
		
	};
      };
    };
}
