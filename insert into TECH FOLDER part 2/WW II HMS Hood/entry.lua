declare_plugin("hms_hood",

{
image     	 = "hms_hood.bmp",
installed 	 = true, 
dirName	  	 = current_mod_path,

fileMenuName = _("hms_hood"),
version		 = "1.2.14",		 
state		 = "installed",
info		 = _("hms_hood"),


encyclopedia_path = current_mod_path .. '/Encyclopedia',
})
----------------------------------------------------------------------------------------
dofile(current_mod_path..'/hms_hood.lua')
dofile(current_mod_path..'/hms_hood_Ammo.lua')


plugin_done()

