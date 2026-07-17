declare_plugin("WW II Auxiliary Cruiser pinguin -  WW II ADC",
----- pinguin
{
image     	 = "WW II Auxiliary Cruiser pinguin.bmp",
installed 	 = true, 
dirName	  	 = current_mod_path,

fileMenuName = _("pinguin"),
version		 = "1.2.14",		 
state		 = "installed",
info		 = _("WW II Auxiliary Cruiser pinguin by WW II ADC"),


encyclopedia_path = current_mod_path .. '/Encyclopedia',
})
---------------------------------------------------------------------------------------

dofile(current_mod_path..'/pinguin.lua')
dofile(current_mod_path..'/pinguin_Mutiny!.lua')
dofile(current_mod_path..'/pinguin_ardo.lua')
dofile(current_mod_path..'/pinguin_ardo_crew.lua')






plugin_done()



