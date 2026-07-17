declare_plugin("hms",

{
image     	 = "hms.bmp",
installed 	 = true, 
dirName	  	 = current_mod_path,

fileMenuName = _("hms"),
version		 = "1.5.4",		 
state		 = "installed",
info		 = _("hms"),



})
----------------------------------------------------------------------------------------
dofile(current_mod_path..'/hms.lua')


plugin_done()