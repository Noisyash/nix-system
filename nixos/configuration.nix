# Edit this configuration file to define what should be installed on
# your system.Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
	imports =
	[ # Include the results of the hardware scan.
		./hardware-configuration.nix
		./home.nix
		./x11.nix
		./boot.nix
		./fonts.nix
		./plymouth.nix
		./stylix.nix
		./mysql.nix
	];

	networking.hostName = "starkeeper-RFMS"; # Define your hostname.
	# networking.wireless.enable = true;# Enables wireless support via wpa_supplicant.
	hardware.bluetooth.enable = true;
	# Configure network proxy if necessary
	# networking.proxy.default = "http://user:password@proxy:port/";
	# networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

	programs.zsh.enable = true;
	users.defaultUserShell = pkgs.zsh;
	environment.shells = with pkgs; [ zsh ];
	# Enable networking
	networking.networkmanager.enable = true;

	# Set your time zone.
	time.timeZone = "Europe/London";

	# Select internationalisation properties.
	i18n = {
		defaultLocale = "en_GB.UTF-8";

		extraLocaleSettings = {
			LC_ADDRESS = "en_GB.UTF-8";
			LC_IDENTIFICATION = "en_GB.UTF-8";
			LC_MEASUREMENT = "en_GB.UTF-8";
			LC_MONETARY = "en_GB.UTF-8";
			LC_NAME = "en_GB.UTF-8";
			LC_NUMERIC = "en_GB.UTF-8";
			LC_PAPER = "en_GB.UTF-8";
			LC_TELEPHONE = "en_GB.UTF-8";
			LC_TIME = "en_GB.UTF-8";
		};

	};

	# Configure console keymap
	console.keyMap = "uk";

	# Define a user account. Don't forget to set a password with ‘passwd’.
	users.users.v = {
		isNormalUser = true;
		description = "V";
		extraGroups = [ "networkmanager" "wheel" ];
		packages = with pkgs; [];
	};

	# Allow unfree packages
	nixpkgs.config.allowUnfree = true;
	
	# List packages installed in system profile. To search, run:
	# $ nix search wget
	nix.settings.experimental-features = [ "nix-command" "flakes" ];
	environment.systemPackages = with pkgs; [
		neovim
		git
		jdk21
		jetbrains.idea-community
		eclipses.eclipse-jee
		vimPlugins.vim-airline-themes
	];
	 environment.pathsToLink = [ "/libexec" ];
#━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
	system.stateVersion = "25.05"; # DO NOT CHANGE┃
#━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛

}
