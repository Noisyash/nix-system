{
	services.xserver = {
		enable = true;
		windowManager.i3.enable = true;
		xkb.layout = "gb";	
	};

	services.libinput = {
		enable = true;
		touchpad.naturalScrolling = true;
	};

	services.displayManager = {
		defaultSession = "none+i3";
	};

	security.pam.services = {
		i3lock.enable = true;
		i3lock-color.enable = true;
		xlock.enable = true;
		xscreensaver.enable=true;
	};
}
