{ pkgs, ... }: {
	home.packages = with pkgs; [
		steam
		libgcc
		kitty
		firefox
	];
}
