declare_plugin("WWII HMS dido_class",
-----WWII dido_class 
{
image     	 = "dido_class.bmp",
installed 	 = true, 
dirName	  	 = current_mod_path,

fileMenuName = _("dido_class"),
version		 = "1.2.14",		 
state		 = "installed",
info		 = _("WWII HMS dido_class  by WW II ADC"),


Skins	=
	{
		{
			name	= _("dido_class"),
			dir		= "Skins/1"
		},
	},



encyclopedia_path = current_mod_path .. '/Encyclopedia',
})
----------------------------------------------------------------------------------------

mount_vfs_texture_path(current_mod_path ..  "/Theme/ME")--for simulator loading window
mount_vfs_texture_path(current_mod_path ..  "/Skins/1/ME")--for simulator loading window


mount_vfs_model_path	(current_mod_path.."/Shapes")
mount_vfs_texture_path  (current_mod_path.."/Textures/dido_class.zip")	
mount_vfs_liveries_path (current_mod_path.."/Liveries")

dofile(current_mod_path..'/dido_class.lua')
dofile(current_mod_path..'/spartan.lua')
dofile(current_mod_path..'/dido_class_Ammo.lua')

plugin_done()

