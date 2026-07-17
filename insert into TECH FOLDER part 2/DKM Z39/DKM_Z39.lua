GT = {};
GT_t.ws = 0;
set_recursive_metatable(GT, GT_t.generic_ship)

GT.visual = {}
GT.visual.shape = "DKM_Z39"
GT.visual.shape_dstr = "DKM_Z39_Sunk"

GT.life = 6000
GT.mass = 7.25e+006
GT.max_velocity = 61
GT.race_velocity = 40
GT.economy_velocity = 30
GT.economy_distance = 1.59272e+007
GT.race_distance = 1.59272e+007
GT.shipLength = 251
GT.Width = 36
GT.Height = 25.6
GT.Length = 106.2
GT.DeckLevel = 7.2

GT.X_nose = 128.612
GT.X_tail = -70.397

GT.Tail_Width = 11
GT.Gamma_max = 0.35
GT.Om = 0.05
GT.speedup = 0.1
GT.R_min = 212.4
GT.distFindObstacles = 368.6

GT.airWeaponDist = 100000
GT.airFindDist = 150000
GT.exhaust = 
{
--	[1] = { size = 0.90 , pos = {1.0 , 26.0, 1.0 } },
	[1] = { size = 0.90 , pos = {0.333 , 27.364, 0.0 } },
}

GT.minPeriscopeDepth = 12.0;
GT.maxPeriscopeDepth = 15.0;


GT.animation_arguments.radar1_rotation = 11; -- вращение радара 1
GT.radar1_period = 3;
GT.animation_arguments.radar2_rotation = -1; -- вращение радара 2 отсутствует
GT.animation_arguments.radar3_rotation = -1; -- вращение радара 3 отсутствует
GT.animation_arguments.luna_lights = -1;

GT.animation_arguments.water_propeller = 8;


GT.propeller_omega_max                 = 120.0




-- {depth, fx_dx, fx_len, fx_width)
--fx_dx - distance from stern to stern fx position
--fx_len - distance from bow to stern fx
--  GT.sternEffectDX = {{2.5, 0.0, 65.5, 1.0},   {6.0, 27, 10.2, 1.0}}   --- valori originali
GT.sternEffectDX = {{1.373, 0.0, 35.0, 1.0}, {6.0, 32.87, 10.2, 1.0}}

--------------------------------------------------------------------------------------------------------------------
--   Damage model 
---------------------------------------------------------------------------------------------------------------------
GT.DM = {
 
	{ area_name = "Torretta",			area_arg = 70,	area_life = 80, area_fire = { pos = {0.1, 3.608, 0.0}, size = 1.5}},
	{ area_name = "Cannone",		    area_arg = 71,	area_life = 50, area_fire = { pos = {8.11, 3.608, 0.0}, size = 1.5}},
	{ area_name = "Scafo_Anteriore",    area_arg = 72,	area_life = 100, area_fire = { pos = {23.0, 1.329, 0.0}, size = 2.5}},
	{ area_name = "Scafo_Posteriore", 	area_arg = 73,	area_life = 100, area_fire = { pos = {-18.5, 1.329, 0.0}, size = 1.0}},
	{ area_name = "Torpedo_G7E_Collision", 	area_arg = 75,	area_life = 100, area_fire = { pos = {-80.5, 4.2, 0.0}, size = 1.0}},
	----- Scafo.
	{ area_name = "Scafo_Prua_Dx",		area_arg = 76,	area_life = 70, area_fire = { pos = {45.0, 4.0, 3.0}, size = 1.5}},
	{ area_name = "Scafo_Prua_Sx", 		area_arg = 73,	area_life = 70, area_fire = { pos = {30.0, 4.0,- 3.0}, size = 1.5}},	
	{ area_name = "Scafo_Poppa_Dx", 		area_arg = 72,	area_life = 60, area_fire = { pos = {-20.0, 2.0, 3.0}, size = 1.5}},
    	{ area_name = "Scafo_Poppa_Sx", 		area_arg = 75,	area_life = 60, area_fire = { pos = {-10.0, 2.0, -3.0}, size = 1.5}},
 -------- Sovrastrutture	
	{ area_name = "Strutture_Poppa",           area_arg = 82,	area_life = 80, area_fire = { pos = {-35.0, 12.0, 0.0}, size = 1.5}},
	{ area_name = "Sala_Comando",	                area_arg = 83,	area_life = 80, area_fire = { pos = {30.0, 12.0, 0.0}, size = 1.5}},
--------- 4 Torri Binate da 380mm	
	{ area_name = "Torre_380_Anton",		area_arg = 96,	area_life = 60, area_fire = { pos = {35.0, 5.0, 0.0}, size =  1.5}},
        { area_name = "Ponte Poppa",		       area_arg = 85,	area_life = 60, area_fire = { pos = {-45.0, 3.0, 0.0}, size = 1.5}}, 	
---- Fletcher sink	
	{ area_name = "Fletcher_Distrutta",    area_arg = 77,	area_life = 60, area_fire = { pos = {5.0, 12.0, 0.0}, size = 2.5}},
	
	
}

---------------------------------------------------------------------------------------
------  Descrizioni Armi -------------------
---------------------------------------------------------------------------------------

-- Source for modifications: https://en.wikipedia.org/wiki/German_battleship_Bismarck
-- ship_FlaK38 (20 mm) naval AAA weapons. Source: https://en.wikipedia.org/wiki/2_cm_Flak_30/38/Flakvierling
-- Used default Mark 15 CIWS Phalanx Block 1 weapon system as template with alterations
GT_t.WS_t.ship_FlaK38 = {name = "2 cm FlaK 38"};
GT_t.WS_t.ship_FlaK38.angles = {
                    {math.rad(180), math.rad(-180), math.rad(-12), math.rad(90)},
                    };
GT_t.WS_t.ship_FlaK38.omegaY = math.rad(115) -- Block 1B
GT_t.WS_t.ship_FlaK38.omegaZ = math.rad(116) -- Block 1B
GT_t.WS_t.ship_FlaK38.pidY = {p=300, i = 0.05, d = 10.0, inn = 1000};
GT_t.WS_t.ship_FlaK38.pidZ = {p=300, i = 0.05, d = 10.0, inn = 1000};
GT_t.WS_t.ship_FlaK38.reference_angle_Z = 0
GT_t.WS_t.ship_FlaK38.LN = {}
GT_t.WS_t.ship_FlaK38.LN[1] = {}
GT_t.WS_t.ship_FlaK38.LN[1].type = 3
GT_t.WS_t.ship_FlaK38.LN[1].distanceMin = 10
GT_t.WS_t.ship_FlaK38.LN[1].distanceMax = 1500 -- effective shooting with 3600 meters
GT_t.WS_t.ship_FlaK38.LN[1].max_trg_alt = 1000
GT_t.WS_t.ship_FlaK38.LN[1].reactionTime = 1.8
GT_t.WS_t.ship_FlaK38.LN[1].beamWidth = math.rad(1);
GT_t.WS_t.ship_FlaK38.LN[1].sensor = {}
set_recursive_metatable(GT_t.WS_t.ship_FlaK38.LN[1].sensor, GT_t.WSN_t[3])
GT_t.WS_t.ship_FlaK38.LN[1].PL = {}
GT_t.WS_t.ship_FlaK38.LN[1].PL[1] = {}
GT_t.WS_t.ship_FlaK38.LN[1].PL[1].ammo_capacity = 1550;
GT_t.WS_t.ship_FlaK38.LN[1].PL[1].shell_name = {"Rh202_20_AP", "Rh202_20_HE"};
GT_t.WS_t.ship_FlaK38.LN[1].PL[1].shell_display_name = "20mm AP+HE";
GT_t.WS_t.ship_FlaK38.LN[1].PL[1].shot_delay = 60/800 -- 3000rpm for Block 0, 4500rpm for Block 1
GT_t.WS_t.ship_FlaK38.LN[1].PL[1].reload_time = 1000000; -- never during the mission (ship autogun)
GT_t.WS_t.ship_FlaK38.LN[1].BR = { {pos = {3.478, 0, 0} }, }


-------------------------------------------------------------------------------------------------
--   Descrizione Cannoni da 105mm
-------------------------------------------------------------------------------------------------

-- SK_C_33 (105 mm) naval artillery weapons. Source: https://en.wikipedia.org/wiki/10.5_cm_FlaK_38
-- Used default Mark 15 CIWS Phalanx Block 1 weapon system as template with alterations
GT_t.WS_t.ship_SK_C_33 = {name = "10.5 cm FlaK 38"};
GT_t.WS_t.ship_SK_C_33.angles = {
                    {math.rad(180), math.rad(-180), math.rad(-3), math.rad(85)},
                    };
GT_t.WS_t.ship_SK_C_33.omegaY = math.rad(115) -- Block 1B
GT_t.WS_t.ship_SK_C_33.omegaZ = math.rad(116) -- Block 1B
GT_t.WS_t.ship_SK_C_33.pidY = {p=300, i = 0.05, d = 10.0, inn = 1000};
GT_t.WS_t.ship_SK_C_33.pidZ = {p=300, i = 0.05, d = 10.0, inn = 1000};
GT_t.WS_t.ship_SK_C_33.reference_angle_Z = 0
GT_t.WS_t.ship_SK_C_33.LN = {}
GT_t.WS_t.ship_SK_C_33.LN[1] = {}
GT_t.WS_t.ship_SK_C_33.LN[1].type = 3
GT_t.WS_t.ship_SK_C_33.LN[1].distanceMin = 10
GT_t.WS_t.ship_SK_C_33.LN[1].distanceMax = 17600 -- effective shooting
GT_t.WS_t.ship_SK_C_33.LN[1].max_trg_alt = 9450 -- effective shooting
GT_t.WS_t.ship_SK_C_33.LN[1].reactionTime = 3
GT_t.WS_t.ship_SK_C_33.LN[1].beamWidth = math.rad(1);
GT_t.WS_t.ship_SK_C_33.LN[1].sensor = {}
set_recursive_metatable(GT_t.WS_t.ship_SK_C_33.LN[1].sensor, GT_t.WSN_t[3])
GT_t.WS_t.ship_SK_C_33.LN[1].PL = {}
GT_t.WS_t.ship_SK_C_33.LN[1].PL[1] = {}
GT_t.WS_t.ship_SK_C_33.LN[1].PL[1].ammo_capacity = 240; -- Currently uses same ammo count as SK_C_38
GT_t.WS_t.ship_SK_C_33.LN[1].PL[1].shell_name = {"SK_C_33_105_HE"};
GT_t.WS_t.ship_SK_C_33.LN[1].PL[1].shell_display_name = "105mm HE";
GT_t.WS_t.ship_SK_C_33.LN[1].PL[1].shot_delay = 60/16.5; -- (16.5 rounds per minute per barrel - average)
GT_t.WS_t.ship_SK_C_33.LN[1].PL[1].reload_time = 1000000; -- never during the mission (ship autogun)
GT_t.WS_t.ship_SK_C_33.LN[1].PL[1].automaticLoader = false;
GT_t.WS_t.ship_SK_C_33.LN[1].BR = { {pos = {3.478, 0, 0} }, }


-------------------------------------------------------------------------------------------------
--   Descrizione Cannoni da 150mm
-------------------------------------------------------------------------------------------------
-- SK_C_28 (150 mm) naval artillery weapons. Source: https://en.wikipedia.org/wiki/15_cm_SK_C/28
-- Used default FMC5 MK45 127mm Navy artillery weapon system as template with alterations
GT_t.WS_t.ship_SK_C_28 = {name = "15 cm SK C/28"}
GT_t.WS_t.ship_SK_C_28.angles = {
					{math.rad(135), math.rad(-135), math.rad(-10), math.rad(40)},
					};
GT_t.WS_t.ship_SK_C_28.omegaY = 0.6
GT_t.WS_t.ship_SK_C_28.omegaZ = 0.6
GT_t.WS_t.ship_SK_C_28.reference_angle_Z = 0
GT_t.WS_t.ship_SK_C_28.LN = {}
GT_t.WS_t.ship_SK_C_28.LN[1] = {}
GT_t.WS_t.ship_SK_C_28.LN[1].type = 6
GT_t.WS_t.ship_SK_C_28.LN[1].xc = 3
GT_t.WS_t.ship_SK_C_28.LN[1].distanceMin = 50
GT_t.WS_t.ship_SK_C_28.LN[1].max_trg_alt = 7500
GT_t.WS_t.ship_SK_C_28.LN[1].reactionTime = 15
GT_t.WS_t.ship_SK_C_28.LN[1].sensor = {}
set_recursive_metatable(GT_t.WS_t.ship_SK_C_28.LN[1].sensor, GT_t.WSN_t[10])
GT_t.WS_t.ship_SK_C_28.LN[1].PL = {}
GT_t.WS_t.ship_SK_C_28.LN[1].PL[1] = {}
GT_t.WS_t.ship_SK_C_28.LN[1].PL[1].ammo_capacity = 240 -- Currently uses same ammo count as SK_C_38
GT_t.WS_t.ship_SK_C_28.LN[1].PL[1].shell_name = {"MK45_127"}; -- Currently uses MK45 127 mm shells (150 mm ammo is WIP)
GT_t.WS_t.ship_SK_C_28.LN[1].PL[1].shot_delay = 60/7.5 -- (7.5 rounds per minute per barrel - average)
GT_t.WS_t.ship_SK_C_28.LN[1].automaticLoader = false;
GT_t.WS_t.ship_SK_C_28.LN[1].reload_time = 240 * 20
GT_t.WS_t.ship_SK_C_28.LN[1].BR = { {pos = {8, 0, 0.1} }, {pos = {8, 0, -0.1} } }

-- Bofors Mk 12 (40 mm) naval AAA weapons. Source: https://en.wikipedia.org/wiki/Bofors_40_mm_gun
-- Used default Mark 15 CIWS Phalanx Block 1 weapon system as template with alterations
GT_t.WS_t.ship_Bofors_40_Mk_12 = {name = "40 mm Bofors Mk 12"};
GT_t.WS_t.ship_Bofors_40_Mk_12.angles = {
                    {math.rad(180), math.rad(-180), math.rad(-5), math.rad(90)},
                    };
GT_t.WS_t.ship_Bofors_40_Mk_12.omegaY = math.rad(115) -- Block 1B
GT_t.WS_t.ship_Bofors_40_Mk_12.omegaZ = math.rad(116) -- Block 1B
GT_t.WS_t.ship_Bofors_40_Mk_12.pidY = {p=300, i = 0.05, d = 10.0, inn = 1000};
GT_t.WS_t.ship_Bofors_40_Mk_12.pidZ = {p=300, i = 0.05, d = 10.0, inn = 1000};
GT_t.WS_t.ship_Bofors_40_Mk_12.reference_angle_Z = 0
GT_t.WS_t.ship_Bofors_40_Mk_12.LN = {}
GT_t.WS_t.ship_Bofors_40_Mk_12.LN[1] = {}
GT_t.WS_t.ship_Bofors_40_Mk_12.LN[1].type = 3
GT_t.WS_t.ship_Bofors_40_Mk_12.LN[1].distanceMin = 10
GT_t.WS_t.ship_Bofors_40_Mk_12.LN[1].distanceMax = 7160 -- effective shooting
GT_t.WS_t.ship_Bofors_40_Mk_12.LN[1].max_trg_alt = 3800
GT_t.WS_t.ship_Bofors_40_Mk_12.LN[1].reactionTime = 1.8
GT_t.WS_t.ship_Bofors_40_Mk_12.LN[1].beamWidth = math.rad(1);
GT_t.WS_t.ship_Bofors_40_Mk_12.LN[1].sensor = {}
set_recursive_metatable(GT_t.WS_t.ship_Bofors_40_Mk_12.LN[1].sensor, GT_t.WSN_t[3])
GT_t.WS_t.ship_Bofors_40_Mk_12.LN[1].PL = {}
GT_t.WS_t.ship_Bofors_40_Mk_12.LN[1].PL[1] = {}
GT_t.WS_t.ship_Bofors_40_Mk_12.LN[1].PL[1].ammo_capacity = 560;
GT_t.WS_t.ship_Bofors_40_Mk_12.LN[1].PL[1].shell_name = {"Boforos_40_Mk12_HE"};
GT_t.WS_t.ship_Bofors_40_Mk_12.LN[1].PL[1].shell_display_name = "40mm HE";
GT_t.WS_t.ship_Bofors_40_Mk_12.LN[1].PL[1].shot_delay = 60/120 -- 120 rpm
GT_t.WS_t.ship_Bofors_40_Mk_12.LN[1].PL[1].reload_time = 1000000; -- never during the mission (ship autogun)
GT_t.WS_t.ship_Bofors_40_Mk_12.LN[1].BR = { {pos = {3.478, 0, 0} }, }


-----------------------------------------------------------------------------------------------------------
-- weapon systems
-----------------------------------------------------------------------------------------------------------

GT.WS = {}
local ws;
GT.WS.maxTargetDetectionRange = 40000;
GT.WS.radar_type              = 102
GT.WS.searchRadarMaxElevation = math.rad(80);

----------------------------------------------------------

ws = GT_t.inc_ws();
GT.WS[ws] = {}
--set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_FlaK38 )
--set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_QF_2_Mk_VIII )
set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_SK_C_33 )
GT.WS[ws].area = 'Sala_Comando'
GT.WS[ws].center = 'CENTER_TOWER_06'
GT.WS[ws].drawArgument1 = 49
GT.WS[ws].drawArgument2 = 50
GT.WS[ws].angles[1][1] = math.rad(150);
GT.WS[ws].angles[1][2] = math.rad(-10);
GT.WS[ws].reference_angle_Y = math.rad(35);  -- valore originale 90
GT.WS[ws].LN[1].fireAnimationArgument = 127;
GT.WS[ws].LN[1].BR[1].recoilTime = 1;
GT.WS[ws].LN[1].BR = 
{
	{
		connector_name = 'POINT_MGUN_1_1',
		recoilArgument = 127,
	},
	{
		connector_name = 'POINT_MGUN_1_2',
		recoilArgument = 127,
	}
}
---------------------------------------------------------------------------------------------------------------------------------------
--- Mini GUN di PRUA lato Destro Prua

ws = GT_t.inc_ws();
GT.WS[ws] = {}
--set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_FlaK38 )
--set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_QF_2_Mk_VIII )
set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_SK_C_33 )
GT.WS[ws].area = 'Sala_Comando'
GT.WS[ws].center = 'CENTER_TOWER_07'
GT.WS[ws].drawArgument1 = 51
GT.WS[ws].drawArgument2 = 52
GT.WS[ws].angles[1][1] = math.rad(-10);
GT.WS[ws].angles[1][2] = math.rad(-150);
GT.WS[ws].reference_angle_Y = math.rad(-35);  -- valore originale 90
GT.WS[ws].LN[1].fireAnimationArgument = 128;
GT.WS[ws].LN[1].BR[1].recoilTime = 1;
GT.WS[ws].LN[1].BR = 
{
	{
		connector_name = 'POINT_MGUN_2_1',
		recoilArgument = 128,
	},
	{
		connector_name = 'POINT_MGUN_2_2',
		recoilArgument = 128,
	}
}
---------------------------------------------------------------------------------------------------------------------------------------
--- Mini GUN di PRUA Centrale

ws = GT_t.inc_ws();
GT.WS[ws] = {}
set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_SK_C_33 )
GT.WS[ws].area = 'Sala_Comando'
GT.WS[ws].center = 'CENTER_TOWER_08'
GT.WS[ws].drawArgument1 = 53
GT.WS[ws].drawArgument2 = 54
---GT.WS[ws].angles[1][1] = math.rad(150);
---GT.WS[ws].angles[1][2] = math.rad(-150);
GT.WS[ws].angles = {
					{math.rad(150), math.rad(0),      math.rad(-10), math.rad(87)},
					{math.rad(-0),  math.rad(-150), math.rad(-10), math.rad(87)},
					};
GT.WS[ws].reference_angle_Y = math.rad(0);  
GT.WS[ws].LN[1].fireAnimationArgument = 129;
GT.WS[ws].LN[1].BR[1].recoilTime = 1;
GT.WS[ws].LN[1].BR = 
{
	{
		connector_name = 'POINT_MGUN_3_1',
		recoilArgument = 129,
	},
	{
		connector_name = 'POINT_MGUN_3_2',
		recoilArgument = 129,
	}
}
----------------------------------------- 6   Mitragliatrici Antieree singole ---------------------------------------------------------
--- Mini GUN di PRUA lato Sinistro Prua
--------------------------------------------------------------------------------------------------------------------------------------- 
--- 1 Sx 
ws = GT_t.inc_ws();
GT.WS[ws] = {}
set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_FlaK38 )
--set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_QF_2_Mk_VIII )
GT.WS[ws].area = 'Sala_Comando'
GT.WS[ws].center = 'CENTER_TOWER_09'
GT.WS[ws].drawArgument1 = 55
GT.WS[ws].drawArgument2 = 56
GT.WS[ws].angles[1][1] = math.rad(150);
GT.WS[ws].angles[1][2] = math.rad(0);
GT.WS[ws].reference_angle_Y = math.rad(35);  
GT.WS[ws].LN[1].fireAnimationArgument = 130;
GT.WS[ws].LN[1].BR[1].connector_name = 'POINT_MGUN_4'
GT.WS[ws].LN[1].BR[1].recoilTime = 1;

-- 2 Sx 
ws = GT_t.inc_ws();
GT.WS[ws] = {}
set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_FlaK38 )
--set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_QF_2_Mk_VIII )
GT.WS[ws].area = 'Sala_Comando'
GT.WS[ws].center = 'CENTER_TOWER_10'
GT.WS[ws].drawArgument1 = 57
GT.WS[ws].drawArgument2 = 58
GT.WS[ws].angles[1][1] = math.rad(150);
GT.WS[ws].angles[1][2] = math.rad(0);
GT.WS[ws].reference_angle_Y = math.rad(35);  
GT.WS[ws].LN[1].fireAnimationArgument = 131;
GT.WS[ws].LN[1].BR[1].connector_name = 'POINT_MGUN_5'
GT.WS[ws].LN[1].BR[1].recoilTime = 1;

-- 3 Sx Poppa
ws = GT_t.inc_ws();
GT.WS[ws] = {}
set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_FlaK38 )
--set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_QF_2_Mk_VIII )
GT.WS[ws].area = 'Sala_Comando'
GT.WS[ws].center = 'CENTER_TOWER_11'
GT.WS[ws].drawArgument1 = 59
GT.WS[ws].drawArgument2 = 60
GT.WS[ws].angles[1][1] = math.rad(18);
GT.WS[ws].angles[1][2] = math.rad(0);
GT.WS[ws].reference_angle_Y = math.rad(135);  
GT.WS[ws].LN[1].fireAnimationArgument = 132;
GT.WS[ws].LN[1].BR[1].connector_name = 'POINT_MGUN_6'
GT.WS[ws].LN[1].BR[1].recoilTime = 1;

-- 4 Dx 
ws = GT_t.inc_ws();
GT.WS[ws] = {}
set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_FlaK38 )
--set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_QF_2_Mk_VIII )
GT.WS[ws].area = 'Sala_Comando'
GT.WS[ws].center = 'CENTER_TOWER_12'
GT.WS[ws].drawArgument1 = 61
GT.WS[ws].drawArgument2 = 62
GT.WS[ws].angles[1][1] = math.rad(0);
GT.WS[ws].angles[1][2] = math.rad(-150);
GT.WS[ws].reference_angle_Y = math.rad(-35);  
GT.WS[ws].LN[1].fireAnimationArgument = 133;
GT.WS[ws].LN[1].BR[1].connector_name = 'POINT_MGUN_7'
GT.WS[ws].LN[1].BR[1].recoilTime = 1;

-- 5 Dx 
ws = GT_t.inc_ws();
GT.WS[ws] = {}
set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_FlaK38 )
--set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_QF_2_Mk_VIII )
GT.WS[ws].area = 'Ponte Poppa'
GT.WS[ws].center = 'CENTER_TOWER_13'
GT.WS[ws].drawArgument1 = 63
GT.WS[ws].drawArgument2 = 64
GT.WS[ws].angles[1][1] = math.rad(0);
GT.WS[ws].angles[1][2] = math.rad(180);
GT.WS[ws].reference_angle_Y = math.rad(150);  
GT.WS[ws].LN[1].fireAnimationArgument = 134;
GT.WS[ws].LN[1].BR[1].connector_name = 'POINT_MGUN_8'
GT.WS[ws].LN[1].BR[1].recoilTime = 1;

-- 6 Dx Poppa
ws = GT_t.inc_ws();
GT.WS[ws] = {}
set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_FlaK38 )
--set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_QF_2_Mk_VIII )
GT.WS[ws].area = 'Ponte Poppa'
GT.WS[ws].center = 'CENTER_TOWER_14'
GT.WS[ws].drawArgument1 = 65
GT.WS[ws].drawArgument2 = 66
GT.WS[ws].angles[1][1] = math.rad(-180);
GT.WS[ws].angles[1][2] = math.rad(0);
GT.WS[ws].reference_angle_Y = math.rad(-150);  
GT.WS[ws].LN[1].fireAnimationArgument = 135;
GT.WS[ws].LN[1].BR[1].connector_name = 'POINT_MGUN_9'
GT.WS[ws].LN[1].BR[1].recoilTime = 1;

----------------------------------------------------------------------------------------------------------------------------------------------------------
-- 5 Torrette Principali
--------------  Torretta Cannone di Prua 1 ----------------------------------------------------------------------------------------------------

ws = GT_t.inc_ws();
GT.WS[ws] = {}
--set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_SK_C_28 )
--set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_QF_4_Mk_XVI )
--set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_FMC5 )
set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_SK_C_28 )
GT.WS[ws].area = 'Torre_380_Anton'
GT.WS[ws].center = 'CENTER_TOWER_01'
GT.WS[ws].drawArgument1 = 0
GT.WS[ws].drawArgument2 = 1
GT.WS[ws].angles[1][1] = math.rad(150);
GT.WS[ws].angles[1][2] = math.rad(-150);
GT.WS[ws].LN[1].BR[1].connector_name = 'POINT_GUN_01'
GT.WS[ws].LN[1].BR[1].recoilArgument = 33;
----GT.WS[ws].LN[1].BR[1].recoilTime = 0.2;  --- valore originale
GT.WS[ws].LN[1].BR[1].recoilTime = 1.0;

----------------------------------------------------------------------------------------------------------------------------------------
-------------  Torretta Cannone di Prua 2 ---------------------------------------------------------------------------------
ws = GT_t.inc_ws();
GT.WS[ws] = {}
--set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_SK_C_28 )
--set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_QF_4_Mk_XVI )
--set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_FMC5 )
set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_SK_C_28 )
GT.WS[ws].area = 'Sala_Comando'
GT.WS[ws].center = 'CENTER_TOWER_02'
GT.WS[ws].drawArgument1 = 13
GT.WS[ws].drawArgument2 = 14
GT.WS[ws].angles[1][1] = math.rad(150);
GT.WS[ws].angles[1][2] = math.rad(-150);
GT.WS[ws].LN[1].BR[1].connector_name = 'POINT_GUN_02'
GT.WS[ws].LN[1].BR[1].recoilArgument = 34;
----GT.WS[ws].LN[1].BR[1].recoilTime = 0.2;  --- valore originale
GT.WS[ws].LN[1].BR[1].recoilTime = 1.0;
----------------------------------------------------------------------------------------------------------------------------------------
----------------------------------------------------------------------------------------------------------------------------------------
--- Torrette di Poppa
--- Torretta Cannone di Poppa 3 ------------------------------------------------------------------------------------------
ws = GT_t.inc_ws();
GT.WS[ws] = {}
--set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_SK_C_28 )
--set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_QF_4_Mk_XVI )
--set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_FMC5 )
set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_SK_C_28 )
GT.WS[ws].area = 'Strutture_Poppa'
GT.WS[ws].center = 'CENTER_TOWER_03'
GT.WS[ws].drawArgument1 = 15
GT.WS[ws].drawArgument2 = 16
GT.WS[ws].reference_angle_Y = math.rad(0);
GT.WS[ws].angles = {
					{math.rad(130), math.rad(30),      math.rad(-5), math.rad(75)},
					{math.rad(-30),  math.rad(-150), math.rad(-5), math.rad(75)},
					};
GT.WS[ws].LN[1].BR[1].connector_name = 'POINT_GUN_03'
GT.WS[ws].LN[1].BR[1].recoilArgument = 35;
GT.WS[ws].LN[1].BR[1].recoilTime = 1.0;

--- Torretta Cannone di Poppa  4 -----------------------------------------------------------------------------------------

ws = GT_t.inc_ws();
GT.WS[ws] = {}
--set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_SK_C_28 )
--set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_QF_4_Mk_XVI )
--set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_FMC5 )
set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_SK_C_28 )
GT.WS[ws].area = 'Strutture_Poppa'
GT.WS[ws].center = 'CENTER_TOWER_04'
GT.WS[ws].drawArgument1 = 17
GT.WS[ws].drawArgument2 = 18
GT.WS[ws].reference_angle_Y = math.rad(180);
GT.WS[ws].angles[1][1] = math.rad(-45);
GT.WS[ws].angles[1][2] = math.rad(45);
GT.WS[ws].LN[1].BR[1].connector_name = 'POINT_GUN_04'
GT.WS[ws].LN[1].BR[1].recoilArgument = 36;
GT.WS[ws].LN[1].BR[1].recoilTime = 1.0;


--- Torretta Cannone di Poppa  5 --------------------------------------------------------------------------------------
ws = GT_t.inc_ws();
GT.WS[ws] = {}
--set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_SK_C_28 )
--set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_QF_4_Mk_XVI )
--set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_FMC5 )
set_recursive_metatable(GT.WS[ws], GT_t.WS_t.ship_SK_C_28 )
GT.WS[ws].area = 'Ponte Poppa'
GT.WS[ws].center = 'CENTER_TOWER_05'
GT.WS[ws].drawArgument1 = 19
GT.WS[ws].drawArgument2 = 20
GT.WS[ws].reference_angle_Y = math.rad(180);
GT.WS[ws].angles[1][1] = math.rad(-45);
GT.WS[ws].angles[1][2] = math.rad(45);
GT.WS[ws].LN[1].BR[1].connector_name = 'POINT_GUN_05'
GT.WS[ws].LN[1].BR[1].recoilArgument = 37;
GT.WS[ws].LN[1].BR[1].recoilTime = 1.0;

--------------------------------------------------------------------------------------------------------------------
--                Parte Finale 
---------------------------------------------------------------------------------------------------------------------
GT.Name = "DKM_Z39"
GT.DisplayName = _("DKM Z39")
GT.Rate = 1500


GT.Sensors = 
{
    OPTIC = {
        "long-range naval optics",
        "long-range naval LLTV",
        "long-range naval FLIR",
    },
	RADAR = {
        "PLAN Search Radar B",
        "052B SAM TR",
    }
};


GT.DetectionRange = GT.WS.maxTargetDetectionRange;
GT.ThreatRange    = GT.WS.maxTargetDetectionRange;
GT.Singleton      = "no";
GT.mapclasskey    = "P0091000038";

if wsType_Submarine then
    GT.attribute = {
        wsType_Navy, wsType_Ship, wsType_Submarine, WSTYPE_PLACEHOLDER,
        "Submarines",
        "RADAR_BAND1_FOR_ARM",
        "DetectionByAWACS",
    };
else
    GT.attribute = {
        wsType_Navy, wsType_Ship, wsType_ArmedShip, wsType_GenericLightArmoredShip,
        "Armed ships",
        "RADAR_BAND1_FOR_ARM",
        "DetectionByAWACS",
    };
end

GT.Categories = {
    { name = "Armed Ship" },
};



add_surface_unit(GT)