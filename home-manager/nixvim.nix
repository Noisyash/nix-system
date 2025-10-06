{config, pkgs, inputs, ...}: {
	imports = [
		inputs.nixvim.homeManagerModules.nixvim
	];
	programs.nixvim = {
		enable = true;
		colorschemes.catppuccin.enable = true;
		viAlias = true;
		vimAlias = true;
		luaLoader.enable = true;
	};
}
