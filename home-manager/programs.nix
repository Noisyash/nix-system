{ pkgs, ... }: {
	home.packages = with pkgs; [
		steam
		libgcc
		firefox
		starship
		networkmanagerapplet
		polybar
		neofetch
		texlive.combined.scheme-full
		conda
		libreoffice-qt6-fresh
		eza
		gimp
		inkscape
		bluetuith
		imagemagick
		xfce.thunar
	];
}
