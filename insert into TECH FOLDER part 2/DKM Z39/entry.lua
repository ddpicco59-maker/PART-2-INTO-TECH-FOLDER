declare_plugin("DKM_Z39",

{
image     	 = "DKM_Z39.bmp",
installed 	 = true, 
dirName	  	 = current_mod_path,

fileMenuName = _("DKM_Z39"),
version		 = "1.2.14",		 
state		 = "installed",
info		 = _("DKM_Z39"),


encyclopedia_path = current_mod_path .. '/Encyclopedia',
})
----------------------------------------------------------------------------------------
mount_vfs_model_path	(current_mod_path.."/Shapes/")

-----             Cartella Textures ---------------------------------------------------


mount_vfs_texture_path  (current_mod_path.."/Textures/Textures_DKM_Z39.zip")



dofile(current_mod_path..'/DKM_Z39_Ammo.lua')
dofile(current_mod_path..'/DKM_Z39.lua')

plugin_done()



