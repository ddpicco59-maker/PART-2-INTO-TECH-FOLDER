-- Marinefahrprahm Naval Ferry Barge
mount_vfs_model_path	(current_mod_path.."/Shapes")
mount_vfs_texture_path  (current_mod_path.."/Textures/")
mount_vfs_texture_path  (current_mod_path.."/Textures/Marinefahrprahm_Naval_Ferry")
mount_vfs_liveries_path (current_mod_path.."/Liveries")
GT = {};
GT_t.ws = 0;

set_recursive_metatable(GT, GT_t.generic_ship)

GT.visual = {}
GT.visual.shape = "Marinefahrprahm"
GT.visual.shape_dstr = ""


GT.animation_arguments.radar1_rotation = 11; -- вращение радара 1
GT.radar1_period = 3;
GT.animation_arguments.radar2_rotation = -1; -- вращение радара 2 отсутствует
GT.animation_arguments.radar3_rotation = -1; -- вращение радара 3 отсутствует
GT.animation_arguments.luna_lights = -1;

GT.life = 2700;
GT.mass = 9.59e+006;
GT.max_velocity = 15.4333
GT.race_velocity = 15.4333
GT.economy_velocity = 10.2889
GT.economy_distance = 1.1112e+007
GT.race_distance = 2.778e+006
GT.shipLength = 152.4 --172.8
GT.Width = 21 --15
GT.Height = 74.4 --37.2
GT.Length = 152.4 --172.8
GT.DeckLevel = 8

---- Primo valore    : avanti/indietro
---- Secondo valore: alto/basso
---- Terzo Valore    : destra/sinistra
---GT.X_nose = 75.7412
---GT.X_tail = -85.9824


GT.X_nose = 30.00

GT.X_tail = -30.00


GT.Tail_Width = 8.0
GT.Gamma_max = 0.35
GT.Om = 0.05
GT.speedup = 0.229734
GT.R_min = 345.6
GT.distFindObstacles = 568.4

	GT.numParking = 1
GT.Plane_Num_ = 0
GT.Helicopter_Num_ = 2

GT.airWeaponDist = 100000
GT.airFindDist = 150000

	
				
			GT.Landing_Point = {-36.0, 10.4, 0.0} 

              --GT.LSOPosition = {0.0, 17.0, 20.70, 0.8, 0.0}

GT.DM = {
    { area_name = "NOSE_R",			        area_arg = 70,	area_life = 110, area_fire = { pos = {57.0, 4.0, 5.0}, size = 0.8}},
    { area_name = "BORT_R",			        area_arg = 71,	area_life = 110, area_fire = { pos = {1.0,  1.0, 5.0}, size = 0.8}},
    { area_name = "KORMA_R", 		        area_arg = 72,	area_life = 110, area_fire = { pos = {-70.0, 2.0, 7.7}, size = 0.8}},
    { area_name = "NOSE_L", 		        area_arg = 73,	area_life = 110, area_fire = { pos = {50.0, 4.0, -5.0}, size = 0.8}},
    { area_name = "BORT_L", 		        area_arg = 74,	area_life = 110, area_fire = { pos = {0.0,  2.0, -8.0}, size = 0.8}},
    { area_name = "KORMA_L", 		        area_arg = 75,	area_life = 110, area_fire = { pos = {-70.0, 2.0, -7.7}, size = 0.8}},
    { area_name = "KORMA_L", 		        area_arg = 75,	area_life = 110, area_fire = { pos = {-72.0, 2.0, 0.0}, size = 0.8}},
	{ area_name = "KORMA_L", 		        area_arg = 75,	area_life = 110, area_fire = { pos = {-60.0, 2.0, 0.0}, size = 0.8}},
	{ area_name = "NOSE_TOP",		        area_arg = 76,	area_life = 80,  area_fire = { pos = {41.5, 7.5, 0.0}, size = 0.5}},
--- { area_name = "RUBKA_TOP",		        area_arg = 77,	area_life = 100,},
	{ area_name = "RUBKA_TOP",		        area_arg = 77,	area_life = 100, area_fire = { pos = {7.0,  20.0, 0.0}, size = 0.8}},
	{ area_name = "HP",				        area_arg = 78,	area_life = 80,  area_fire = { pos = {-40.0, 7.6, 0.0}, size = 0.5}},
	{ area_name = "KORMA_BACK", 	        area_arg = 79,	area_life = 110, area_fire = { pos = {-85.7, 2.0, 0.0}, size = 0.5}},
	{ area_name = "KABINA",			        area_arg = 80,	area_life = 220, area_fire = { pos = {20.8, 18.0   , 0.0}, size = 1.5}},
	{ area_name = "BORT_TOP_BACK", 	        area_arg = 81,	area_life = 80,  area_fire = { pos = {-61.7, 5.9, 0.0}, size = 0.5}},
	{ area_name = "NADSTROYKA",		        area_arg = 82,	area_life = 220, area_fire = { pos = {-23.0, 12.0, 0.0}, size = 1.5}},
	{ area_name = "SUPERSTRUCTURE_Mid",	    area_arg = 83,	area_life = 320, area_fire = { pos = {5.6, 9.8, 0.0}, size = 1.5}},
	{ area_name = "KORMA_TOP", 		        area_arg = 84,	area_life = 40, area_fire = { pos = {-76.7, 3.4, 0.0}, size = 1.0}},
    { area_name = "TOWER_NOSE",		        area_arg = 97,	area_life = 60, area_fire = { pos = {55.2, 8.2, 0.0}, size = 0.5}},
	{ area_name = "TOWER_KORMA",          	area_arg = 98,	area_life = 60, area_fire = { pos = {-49.0, 3.5, 0.0}, size = 0.5}},
    { area_name = "ZA_R",			        area_arg = 99,	area_life = 27, area_fire = { pos = {3.7, 17.15, 6.25}, size = 0.5}},
    { area_name = "ZA_L",			        area_arg = 100,	area_life = 27, area_fire = { pos = {30.0,  12.0, 0.0}, size = 0.5}}, --- CIWS Prua
}


-- weapon systems
GT.WS = {}
local ws;
GT.WS.maxTargetDetectionRange = 450000;
GT.WS.radar_type = 102

----------------------------------------------------------------------------------
-- Artillery Guns
--------------  classe Spruance: Torretta Cannone di prua 
ws = GT_t.inc_ws();
GT.WS[ws] = {}
set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_FMC5 )
GT.WS[ws].area = 'TOWER_NOSE'
GT.WS[ws].center = 'CENTER_TOWER_12'
GT.WS[ws].drawArgument1 = 0
GT.WS[ws].drawArgument2 = 1
GT.WS[ws].angles[1][1] = math.rad(170);
GT.WS[ws].angles[1][2] = math.rad(-170);
GT.WS[ws].LN[1].BR[1].connector_name = 'Point_Gun_01'
GT.WS[ws].LN[1].BR[1].recoilArgument = 33;
GT.WS[ws].LN[1].BR[1].recoilTime = 0.2;

ws = GT_t.inc_ws();
GT.WS[ws] = {}
set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_FMC5 )
GT.WS[ws].area = 'TOWER_KORMA'
GT.WS[ws].center = 'CENTER_TOWER_13'
GT.WS[ws].drawArgument1 = 13
GT.WS[ws].drawArgument2 = 14
GT.WS[ws].angles[1][1] = math.rad(170);
GT.WS[ws].angles[1][2] = math.rad(-170);
GT.WS[ws].LN[1].BR[1].connector_name = 'Point_Gun_02'
GT.WS[ws].LN[1].BR[1].recoilArgument = 33;
GT.WS[ws].LN[1].BR[1].recoilTime = 0.2;

------------------------------------------------------------------------------------
-- Bushmaster Autogun Poppa sinistra
ws = GT_t.inc_ws();
GT.WS[ws] = {}
GT.WS[ws].center = 'Center_Tower_05'
GT.WS[ws].drawArgument1 = 40
GT.WS[ws].drawArgument2 = 41
GT.WS[ws].angles = {
                    {math.rad(35), math.rad(-160), math.rad(-5), math.rad(40)},
                    };
GT.WS[ws].reference_angle_Y = math.rad(180);
__LN = add_launcher(GT.WS[ws], GT_t.LN_t.automatic_gun_25mm);
__LN.BR[1].connector_name = 'Point_Gun_03'
__LN.fireAnimationArgument = 120;
----------------------------------------------------------------------------------------------------------------------------
-- Bushmaster Autogun Poppa Destra
ws = GT_t.inc_ws();
GT.WS[ws] = {}
GT.WS[ws].center = 'Center_Tower_06'
GT.WS[ws].drawArgument1 = 38
GT.WS[ws].drawArgument2 = 39
GT.WS[ws].angles = {
                    {math.rad(-10), math.rad(170), math.rad(-5), math.rad(40)},
                    };
GT.WS[ws].reference_angle_Y = math.rad(-180);
__LN = add_launcher(GT.WS[ws], GT_t.LN_t.automatic_gun_25mm);
__LN.BR[1].connector_name = 'Point_Gun_04'
__LN.fireAnimationArgument = 121;


-- MiniGun Right Prua
ws = GT_t.inc_ws();
GT.WS[ws] = {}
GT.WS[ws].center = 'Center_Tower_08'
GT.WS[ws].drawArgument1 = 34
GT.WS[ws].drawArgument2 = 35
GT.WS[ws].angles = {
                    {math.rad(-170), math.rad(-0), math.rad(-5), math.rad(40)},
                    };
GT.WS[ws].reference_angle_Y = math.rad(180);
__LN = add_launcher(GT.WS[ws], GT_t.LN_t.automatic_gun_25mm);
__LN.BR[1].connector_name = 'Point_Gun_08'
__LN.fireAnimationArgument = 123;



-- MiniGun Right Prua
ws = GT_t.inc_ws();
GT.WS[ws] = {}
GT.WS[ws].center = 'Center_Tower_07'
GT.WS[ws].drawArgument1 = 36
GT.WS[ws].drawArgument2 = 37
GT.WS[ws].angles = {
                    {math.rad(170), math.rad(0), math.rad(-5), math.rad(40)},
                    };
GT.WS[ws].reference_angle_Y = math.rad(0);
__LN = add_launcher(GT.WS[ws], GT_t.LN_t.automatic_gun_25mm);
__LN.BR[1].connector_name = 'Point_Gun_07'
__LN.fireAnimationArgument = 122;


-- MiniGun Right Prua
ws = GT_t.inc_ws();
GT.WS[ws] = {}
GT.WS[ws].center = 'Center_Tower_08'
GT.WS[ws].drawArgument1 = 44
GT.WS[ws].drawArgument2 = 45
GT.WS[ws].angles = {
                    {math.rad(170), math.rad(0), math.rad(-5), math.rad(40)},
                    };
GT.WS[ws].reference_angle_Y = math.rad(0);
__LN = add_launcher(GT.WS[ws], GT_t.LN_t.automatic_gun_25mm);
__LN.BR[1].connector_name = 'Point_Gun_08'
__LN.fireAnimationArgument = 124;



------------------------------------------------------------------------------------

GT.Name = "Marinefahrprahm"
GT.DisplayName = _("WW II Marinefahrprahm")
GT.Rate = 5500

GT.Sensors = {  OPTIC = {"long-range naval optics", "long-range naval LLTV"},
                RADAR = {
                    "seasparrow tr",
                    "carrier search radar",
                },
            };

GT.DetectionRange  = GT.airFindDist;
GT.ThreatRange = GT.airWeaponDist;
GT.Singleton   ="no";
GT.mapclasskey = "P0091000067";
GT.attribute = {wsType_Navy,wsType_Ship,wsType_ArmedShip,TICONDEROGA,
                    "Cruisers",
                    "RADAR_BAND1_FOR_ARM",
                    "DetectionByAWACS",
				};

GT.Categories = {
					
					{name = "Armed Ship"},
					{name = "HelicopterCarrier"}
					
				};
				
add_surface_unit(GT)

