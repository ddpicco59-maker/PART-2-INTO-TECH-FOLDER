declare_plugin("Marinefahrprahm",
----- Marinefahrprahm Naval Ferry Barge
{
image     	 = "Marinefahrprahm.bmp",
installed 	 = true, 
dirName	  	 = current_mod_path,

fileMenuName = _("Marinefahrprahm"),
version		 = "1.2.14",		 
state		 = "installed",
info		 = _("Marinefahrprahm Naval Ferry Barge"),


encyclopedia_path = current_mod_path .. '/Encyclopedia',
})
----------------------------------------------------------------------------------------

dofile(current_mod_path..'/Marinefahrprahm.lua')

plugin_done()