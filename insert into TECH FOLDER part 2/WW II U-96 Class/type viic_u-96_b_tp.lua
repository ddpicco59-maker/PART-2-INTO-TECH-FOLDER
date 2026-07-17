-- ix-b
mount_vfs_model_path	(current_mod_path.."/Shapes")
--mount_vfs_liveries_path (current_mod_path.."/Liveries")
mount_vfs_texture_path  (current_mod_path.."/Textures/U-96.zip")

GT = {};
GT_t.ws = 0;

set_recursive_metatable(GT, GT_t.generic_ship)

GT.visual = {}
GT.visual.shape = "type viic_u-96_b_tp"
GT.visual.shape_dstr = ""


GT.life = 100; -- was 6800
GT.mass = 22000e+007;
GT.max_velocity = 61.4880
GT.race_velocity = 15.4333
GT.economy_velocity = 14.2889
GT.economy_distance = 9.3312e+007
GT.race_distance = 30.778e+006
GT.shipLength = 74
GT.Width = 26.8
GT.Height = 41 
GT.Length = 74
GT.DeckLevel = 16.867
GT.X_nose = 33
GT.X_tail = -14
GT.Tail_Width = 5
GT.Gamma_max = 0.35
GT.Om = 0.05
GT.speedup = 0.567114
GT.R_min = 40
GT.distFindObstacles = 90

GT.numParking = 5
GT.Plane_Num_ = 0
GT.Helicopter_Num_ = 5

GT.airWeaponDist = 12000
GT.airFindDist = 25000



GT.Landing_Point = {-85.458389, 8.940491, 0.000000} 

GT.LSOPosition =  {-10.753042, 27.057690, 2.026296, 09.0, 0.0} 


	
-- weapon systems
GT.WS = {};
GT.WS.maxTargetDetectionRange = 3000;

local ws = GT_t.inc_ws();
GT.WS[ws] = {};
GT.WS[ws].newZ = true;
GT.WS[ws].center = 'CENTER_TOWER';
GT.WS[ws].maxBottom = math.rad(-12);
GT.WS[ws].maxTop = math.rad(45);
GT.WS[ws].maxLeft = math.rad(180);
GT.WS[ws].maxRight = -math.rad(180);
GT.WS[ws].drawArgument1 = 0;
GT.WS[ws].drawArgument2 = 1;
GT.WS[ws].pidY = {p=20,i=0.02,d=4,inn=1.5,};
GT.WS[ws].pidZ = {p=20,i=0.02,d=4,inn=2.0,};
GT.WS[ws].omegaY = math.rad(30);
GT.WS[ws].omegaZ = math.rad(20);
GT.WS[ws].reference_angle_Z = math.rad(0);
GT.WS[ws].angles_mech = {
					{math.rad(180), math.rad(-180), math.rad(-12), math.rad(45)},
}
GT.WS[ws].angles = {
					{math.rad(50), math.rad(0), math.rad(-12), math.rad(45)},
					{math.rad(0), math.rad(50), math.rad(-12), math.rad(45)},
}
__LN = add_launcher(GT.WS[ws], GT_t.LN_t.automatic_gun_25mm);
--__LN.connectorFire = false;
__LN.major_weapon = true;
__LN.fireAnimationArgument = 23;
__LN.PL[1].ammo_capacity = 500;
__LN.BR[1].connector_name = 'POINT_GUN';
__LN.customViewPoint = { "genericAAA", {-1.0, 0.3, 0 }, };

ws = GT_t.inc_ws();
GT.WS[ws] = {}
set_recursive_metatable(GT.WS[ws], GT_t.WS_t.AK100)
GT.WS[ws].center = 'CENTER_AK100'
GT.WS[ws].drawArgument1 = 13
GT.WS[ws].drawArgument2 = 14
GT.WS[ws].LN[1].BR[1].connector_name = 'POINT_AK100'
GT.WS[ws].LN[1].BR[1].recoilArgument = 117;
GT.WS[ws].LN[1].BR[1].recoilTime = 0.4;



GT.Sensors = { OPTIC = {"long-range naval optics", "long-range naval LLTV"}, }

GT.Name = "type viic_u-96_b_tp"
GT.DisplayName = _("WW II U-96 Rotorua v2-tc")
GT.Rate = 1500


GT.DetectionRange  = GT.airFindDist;
GT.ThreatRange = GT.airWeaponDist;
GT.Singleton   ="no";
GT.mapclasskey = "P0091000039";
GT.attribute = {wsType_Navy,wsType_Ship,wsType_ArmedShip,TICONDEROGA,
				                    "Armed ships",
				                    
								};
				GT.Categories = {
									{name = "Armed Ship"}
									
				};
				                

add_surface_unit(GT)