declare_plugin("WWII HMS Illustrious ",
-----WWII HMS Illustrious 
{
image     	 = "illustrious.bmp",
installed 	 = true, 
dirName	  	 = current_mod_path,

fileMenuName = _("illustrious"),
version		 = "1.2.14",		 
state		 = "installed",
info		 = _("WWII HMS Illustrious  by WW II ADC"),


Skins	=
	{
		{
			name	= _("illustrious"),
			dir		= "Skins/1"
		},
	},



encyclopedia_path = current_mod_path .. '/Encyclopedia',
})
----------------------------------------------------------------------------------------

mount_vfs_texture_path(current_mod_path ..  "/Theme/ME")--for simulator loading window
mount_vfs_texture_path(current_mod_path ..  "/Skins/1/ME")--for simulator loading window


mount_vfs_model_path	(current_mod_path.."/Shapes")
mount_vfs_texture_path  (current_mod_path.."/Textures/illustrious_textures.zip")	
mount_vfs_liveries_path (current_mod_path.."/Liveries")

dofile(current_mod_path..'/illustrious.lua')
dofile(current_mod_path..'/illustrious_flag.lua')
dofile(current_mod_path..'/illustrious_Ammo.lua')

plugin_done()

