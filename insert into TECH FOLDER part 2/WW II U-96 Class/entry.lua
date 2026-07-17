declare_plugin("U-96 Class",
{
--image     	 = "FC.bmp",
installed 	 = true, -- if false that will be place holder , or advertising
dirName	  	 = current_mod_path,
version		 = "beta",		 
state		 = "installed",
--info		 = _("beta"),
--binaries   =

--Skins	= 
	{
		{
			name	= "U-96 Class",
			dir		= "Theme"
		},
	},

}
)
-- ---------------------------------------------------------------------------------------
dofile(current_mod_path..'/black_osprey_p.lua')
dofile(current_mod_path..'/black_osprey_tp.lua')
dofile(current_mod_path..'/black_osprey_s.lua')
dofile(current_mod_path..'/black_osprey_t.lua')
dofile(current_mod_path..'/type viic_u-96_b_tp.lua')
dofile(current_mod_path..'/type viic_u-96_t.lua')
dofile(current_mod_path..'/type viic_u-96_s.lua')
dofile(current_mod_path..'/type viic_u-96_p.lua')




plugin_done()-- finish declaration , clear temporal data
