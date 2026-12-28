module("F-14", package.seeall)

local Color = require("Scripts.DCS-BIOS.lib.modules.Color")
local CommonPositions = require("Scripts.DCS-BIOS.lib.modules.CommonPositions")
local Functions = require("Scripts.DCS-BIOS.lib.common.Functions")
local Module = require("Scripts.DCS-BIOS.lib.modules.Module")

--- @class F_14: Module
local F_14 = Module:new("F-14", 0x1200, { "F-14B", "F-14A-95-GR", "F-14A-135-GR", "F-14A-135-GR-Early", "F-14BU" })

--v4.6b by WarLord,ArturDCS,Matchstick and Bullitt
local devices = {
	PROXY = 1,
	ICS = 2,
	ARC159 = 3,
	ARC182 = 4,
	COUNTERMEASURES = 5,
	EPOXY = 6,
	LANTIRN = 7,
	SENSORS = 8,
	FMSENSOR = 9,
	MULTICREW = 10,
	BITPANEL = 11,
	COCKPITMECHANICS = 12,
	HYDRAULICS = 13,
	AICS = 14,
	ELECTRICS = 15,
	PNEUMATICS = 16,
	WINGSWEEP = 17,
	GEARHOOK = 18,
	FLAPS = 19,
	ENGINE = 20,
	FUELSYSTEM = 21,
	AFCS = 22,
	CADC = 23,
	CAP = 24,
	ACCELEROMETER = 25,
	AOASYSTEM = 26,
	CLOCK = 27,
	MACHANDAIRSPEED = 28,
	BAROALTIMETER = 29,
	RADARALTIMETER = 30,
	STDBYAI = 31,
	TURNANDSLIP = 32,
	VERTICALVEL = 33,
	STANDBYCOMPASS = 34,
	WARNINGLIGHTS = 35,
	FCINSTRUMENTS = 36,
	BDHI = 37,
	TCS = 38,
	RADAR = 39,
	HUD = 40,
	HSD = 41,
	VDI = 42,
	TID = 43,
	ECMD = 44,
	HELMET_DEVICE = 45,
	NAV_INTERFACE = 46,
	TACAN = 47,
	ILS = 48,
	IMU = 49,
	INS = 50,
	AHRS = 51,
	DATALINK = 52,
	DECM = 53,
	RWR = 54,
	WEAPONS = 55,
	WALKMAN = 56,
	HOTAS = 57,
	HCU = 58,
	DEBUGDISPLAY = 59,
	CONTROLS = 60,
	KNEEBOARD = 61,
	JESTERAI = 62,
	WCS = 63,
	IFF = 64,
	AUTO = 65,
	PADLOCK = 66,
	FIRE = 67,
	AUTOPILOT = 68,
	REPAIR_DEVICE = 69,
	AVIONICSCORE = 70,
	RWR_INTERFACE = 71,
	TARPS = 72,
	EFFECTS_AND_IMMERSIVES = 73,
	BROWSERS = 74,
	VIRTUAL_BROWSER = 75,
	MANUAL = 76,
	GREASE_PENCIL = 77,
	BOMBING_TOOL = 78,
	CHECKLIST_TOOL = 79,
	CHARACTER_CUSTOMIZER = 80,
	CDNU = 81,
	TACTICAL_IMAGING_SET = 82,
	SPARKLES = 83,
	POLAROID_CAMERA = 84,
	VHS_CAMERA = 85,
	CHARACTER_CUSTOMIZER_UI = 86,
	MOVABLE_CLICKABLE_UPDATER = 87,
}

local indicators = {
	HSD = 6,
	PLT_UHF = 10,
	PLT_UHF_REMOTE = 11,
	RIO_UHF_REMOTE = 12,
	RIO_VUHF = 14,
	PLT_VUHF_REMOTE = 15,
}

-- remove Arg# Stick 33, Bodies 3334

----------------------------------------- Extra Functions

--- Adds a new indicator light with a draw arg range of [0.5, 0.6) (often used by multicolor lights when they are red)
--- @param identifier string the unique identifier for the control
--- @param arg_number integer the dcs argument number
--- @param category string the category in which the control should appear
--- @param description string additional information about the control
--- @param attributes LedAttributes? additional control attributes
function F_14:defineIndicatorLightZone1(identifier, arg_number, category, description, attributes)
	self:defineGatedIndicatorLight(identifier, arg_number, 0.5, 0.6, category, description, attributes)
end

--- Adds a new indicator light with a draw arg range of [0.75, 1) (often used by multicolor lights when they are green)
--- @param identifier string the unique identifier for the control
--- @param arg_number integer the dcs argument number
--- @param category string the category in which the control should appear
--- @param description string additional information about the control
--- @param attributes LedAttributes? additional control attributes
function F_14:defineIndicatorLightZone2(identifier, arg_number, category, description, attributes)
	self:defineGatedIndicatorLight(identifier, arg_number, 0.75, 1, category, description, attributes)
end

--- Adds a new indicator light for the top light of LANTIRN dual-light buttons
--- @param identifier string the unique identifier for the control
--- @param arg_number integer the dcs argument number
--- @param category string the category in which the control should appear
--- @param description string additional information about the control
function F_14:defineIndicatorLightLANTTop(identifier, arg_number, category, description)
	self:defineGatedIndicatorLight(identifier, arg_number, 0.25, 0.55, category, description, { color = Color.GREEN })
end

--- @deprecated - the top and bottom lights should be used instead
function F_14:defineIndicatorLightLANT(identifier, arg_number, category, description)
	self:defineGatedIndicatorLight(identifier, arg_number, 0.5, 0.55, category, description, { deprecated = { since = "0.11.6" } })
end

--- Adds a new indicator light for the bottom light of LANTIRN dual-light buttons
--- @param identifier string the unique identifier for the control
--- @param arg_number integer the dcs argument number
--- @param category string the category in which the control should appear
--- @param description string additional information about the control
function F_14:defineIndicatorLightLANTBottom(identifier, arg_number, category, description)
	self:defineGatedIndicatorLight(identifier, arg_number, 0.5, 1, category, description, { color = Color.GREEN })
end

-- it's not clear why the range is -1 to 2 - the controls are defined as -1 to 1, but for some reason they end up at 2 instead
--- Adds a two-position toggle switch with a control range of -1 to 2
--- @param identifier string the unique identifier for the control
--- @param device_id integer the dcs device id
--- @param command integer the dcs command
--- @param arg_number integer the dcs argument number
--- @param category string the category in which the control should appear
--- @param description string additional information about the control
--- @param attributes SwitchAttributes? additional control attributes
--- @return Control control the control which was added to the module
function F_14:defineModuleDefaultToggleSwitch(identifier, device_id, command, arg_number, category, description, attributes)
	return self:defineToggleSwitchManualRange(identifier, device_id, command, arg_number, { -1, 2 }, category, description, attributes)
end

--- Returns whether the current module is the upgrade version
--- @return boolean
local function is_bu()
	return Module.get_module_name() == "F-14BU"
end

--- Computes the indicator id based on the current module.
--- @param indicator_id integer the base model indicator id
--- @return integer indicator_id the indicator id for the current module
local function get_indicator_id(indicator_id)
	if is_bu() then
		if indicator_id > 7 then
			return indicator_id - 6
		end

		if indicator_id < 2 then
			return indicator_id
		end

		return -1 -- indicators 2-7 are exclusive to the A/B models
	end

	return indicator_id
end

local steer_mode = "2"

F_14:addExportHook(function(dev0)
	steer_mode = "2"

	if dev0:get_argument_value(1002) == 1 then --TACAN
		steer_mode = "1"
	elseif dev0:get_argument_value(1003) == 1 then --DEST
		steer_mode = "2"
	elseif dev0:get_argument_value(1004) == 1 then --AWL/PCD
		steer_mode = "3"
	elseif dev0:get_argument_value(1005) == 1 then --Vector
		steer_mode = "4"
	elseif dev0:get_argument_value(1006) == 1 then --Manual
		steer_mode = "5"
	end
end)

local hsd_ind = {}

F_14:addExportHook(function()
	hsd_ind = Module.parse_indication(get_indicator_id(indicators.HSD))
end)

--- returns zero
--- @return integer 0
local function zero()
	return 0
end

--- builds a gauge with two static zeroes at the end
--- @param dev0 CockpitDevice dcs device 0
--- @param arguments integer[] dcs arguments
--- @return integer
local function build_fuel_gauge_from_arguments(dev0, arguments)
	return Module.build_gauge_from_arguments(dev0, arguments) * 100
end

--- Inserts a separator into the middle of a 6-character radio line
--- @param line string
--- @param separator string
--- @return string
local function insert_radio_separator(line, separator)
	if not line or not separator then
		return ""
	end

	return line:sub(1, 3) .. Functions.pad_left(separator, 1) .. line:sub(4)
end

--- Gets a radio display
--- @param indicator_id integer the indicator to read
--- @return string display value
local function get_radio_display(indicator_id)
	local data = Module.parse_indication(get_indicator_id(indicator_id))
	return insert_radio_separator(data[3], data[4])
end

----------------------------------------- BIOS-Profile

local ROLLER_POSITIONS = { "1", "2", "3", "4", "5", "6", "7", "8", "9" }
local ZERO_TO_NINE = { "0", "1", "2", "3", "4", "5", "6", "7", "8", "9" }

-- Hydraulics
F_14:defineToggleSwitch("PLT_HYD_TRANS_PUMPLT_SW", devices.HYDRAULICS, 3001, 629, "Hydraulics", "PILOT Hydraulic Transfer Pump Switch", { positions = { "NORMAL", "SHUTOFF" } })
F_14:defineToggleSwitch("PLT_HYD_TRANS_PUMPLT_COVER", devices.HYDRAULICS, 3002, 630, "Hydraulics", "PILOT Hydraulic Transfer Pump Switch Cover", { positions = CommonPositions.COVER })
F_14:defineToggleSwitch("PLT_HYD_ISOL_SW", devices.HYDRAULICS, 3005, 631, "Hydraulics", "PILOT Hydraulic Isolation Switch", { positions = { "T.O./LDG", "FLT" } })
F_14:define3PosTumb("PLT_HYD_EMERG_FCONTR_SW", devices.HYDRAULICS, 3003, 928, "Hydraulics", "PILOT Hydraulic Emergency Flight Control Switch", { positions = { "AUTO (LOW)", "LOW", "HIGH" } })
F_14:defineToggleSwitch("PLT_HYD_EMERG_FCONTR_COVER", devices.HYDRAULICS, 3004, 615, "Hydraulics", "PILOT Hydraulic Emergency Flight Control Switch Cover", { positions = CommonPositions.COVER })
F_14:defineToggleSwitch("PLT_HYD_HAND_PUMP", devices.HYDRAULICS, 3006, 13133, "Hydraulics", "PILOT Hydraulic Hand Pump") --632

-- Master Reset
F_14:definePushButton("PLT_MASTER_RESET", devices.CADC, 3058, 1071, "Master Reset", "PILOT MASTER RESET")

-- AICS
F_14:defineToggleSwitch("PLT_INLET_RAMPS_L", devices.AICS, 3007, 2100, "AICS", "PILOT Stow Inlet Ramps Left Switch", { positions = { "AUTO", "STOW" } })
F_14:defineToggleSwitch("PLT_INLET_RAMPS_R", devices.AICS, 3008, 2101, "AICS", "PILOT Stow Inlet Ramps Right Switch", { positions = { "AUTO", "STOW" } })

-- Wing Sweep
F_14:defineToggleSwitch("PLT_EMERG_WING_SWEEPLT_COVER", devices.WINGSWEEP, 3029, 317, "Wing Sweep", "PILOT Emergency Wing Sweep Handle Cover", { positions = CommonPositions.COVER })
F_14:definePotentiometer("PLT_EMERG_WING_SWEEPLT_LEVER", devices.WINGSWEEP, 3031, 384, { 0, 1 }, "Wing Sweep", "PILOT Emergency Wing Sweep Handle")
F_14:defineToggleSwitch("PLT_EMERG_WING_SWEEPLT_POP", devices.WINGSWEEP, 3030, 15096, "Wing Sweep", "PILOT Emergency Wing Sweep Handle Pop out")

--Radar Altimeter
F_14:definePushButton("PLT_RADAR_ALT_BIT", devices.RADARALTIMETER, 3485, 16020, "Radar Altimeter", "PILOT Radar Altimeter BIT Test Button")
F_14:defineRotary("PLT_RADAR_ALT_KNOB", devices.RADARALTIMETER, 3484, 308, "Radar Altimeter", "PILOT Radar Altimeter Control Knob")

-- Airspeed Indicator
F_14:definePushButton("PLT_AIRSPD_KNOB_PUSH", devices.MACHANDAIRSPEED, 3492, 2127, "Airspeed Indicator", "PILOT Airspeed Indicator Bug Push Knob")
F_14:defineRotary("PLT_AIRSPD_KNOB", devices.MACHANDAIRSPEED, 3491, 310, "Airspeed Indicator", "PILOT Airspeed Indicator Bug Knob")
F_14:definePushButton("RIO_AIRSPD_KNOB_PUSH", devices.MACHANDAIRSPEED, 3651, 255, "Airspeed Indicator", "RIO Airspeed Indicator Bug Push Knob")
F_14:defineRotary("RIO_AIRSPD_KNOB", devices.MACHANDAIRSPEED, 3652, 254, "Airspeed Indicator", "RIO Airspeed Indicator Bug Knob")

-- Altimeter
F_14:define3PosTumb("PLT_ALTIMETER_MODE", devices.BAROALTIMETER, 3487, 307, "Altimeter", "PILOT Altimeter Mode Switch", { positions = { "STDBY", "NORM", "RESET" } })
F_14:defineRotary("PLT_ALTIMETER_KNOB", devices.BAROALTIMETER, 3486, 306, "Altimeter", "PILOT Altimeter Pressure Setting")

-- RIO Altimeter
F_14:define3PosTumb("RIO_ALTIMETER_MODE", devices.BAROALTIMETER, 3490, 20307, "Altimeter", "RIO Altimeter Mode Switch", { positions = { "STDBY", "NORM", "RESET" } })
F_14:defineRotary("RIO_ALTIMETER_KNOB", devices.BAROALTIMETER, 3489, 20306, "Altimeter", "RIO Altimeter Pressure Setting")

-- Gear
F_14:defineToggleSwitch("PLT_GEAR_LEVER", devices.GEARHOOK, 3016, 326, "Gear", "PILOT Landing Gear Lever", { positions = { "UP", "DN" } })
F_14:defineToggleSwitch("PLT_GEAR_LEVER_EMERG", devices.GEARHOOK, 3646, 16015, "Gear", "PILOT Landing Gear Lever emergency extend")
F_14:definePushButton("PLT_LAUNCHBAR_ABORT", devices.GEARHOOK, 3672, 497, "Gear", "PILOT Launch Bar Abort")
F_14:defineToggleSwitch("PLT_LAUNCHBAR_ABORT_COVER", devices.GEARHOOK, 3673, 496, "Gear", "PILOT Launch Bar Abort Switch Cover", { positions = CommonPositions.COVER })
F_14:define3PosTumb("PLT_NOSE_STRUT_SW", devices.GEARHOOK, 3019, 1075, "Gear", "PILOT Nose Strut Compression Switch", { positions = { "KNEEL", "OFF", "EXTD" } })

-- Hook
F_14:defineToggleSwitch("PLT_HOOK_LEVER", devices.GEARHOOK, 3021, 238, "Gear", "PILOT Hook Extension Handle", { positions = { "UP", "DN" } })
F_14:defineToggleSwitch("PLT_HOOK_LEVER_EMERG", devices.GEARHOOK, 3022, 15078, "Gear", "PILOT Hook Extension Handle cycle emergency mode")

-- Brakes
F_14:define3PosTumb("PLT_ANTI_SKID_SW", devices.GEARHOOK, 3014, 1072, "Brakes", "Anti-Skid Spoiler BK Switch", { positions = { "SPOILER BK", "OFF", "BOTH" } })
F_14:defineToggleSwitch("PLT_PARK_BRAKE", devices.GEARHOOK, 3013, 237, "Brakes", "PILOT Parking Brake Handle")

-- SAS
F_14:defineToggleSwitch("PLT_AFCS_PITCH", devices.AFCS, 3034, 2106, "SAS", "PILOT AFCS Stability Augmentation - Pitch")
F_14:defineToggleSwitch("PLT_AFCS_ROLL", devices.AFCS, 3035, 2107, "SAS", "PILOT AFCS Stability Augmentation - Roll")
F_14:defineToggleSwitch("PLT_AFCS_YAW", devices.AFCS, 3036, 2108, "SAS", "PILOT AFCS Stability Augmentation - Yaw")

-- Autopilot
F_14:define3PosTumb("PLT_AUTOPLT_VECTOR_CARRIER", devices.AFCS, 3037, 2109, "Autopilot", "PILOT Autopilot", { positions = { "ACL", "OFF", "VEC/PCD" } })
F_14:defineToggleSwitch("PLT_AUTOPLT_ALT", devices.AFCS, 3038, 2110, "Autopilot", "PILOT Autopilot - Altitude Hold")
F_14:define3PosTumb("PLT_AUTOPLT_HDG", devices.AFCS, 3039, 2111, "Autopilot", "PILOT Autopilot", { positions = { "GT", "OFF", "HDG" } })
F_14:defineModuleDefaultToggleSwitch("PLT_AUTOPLT_ENGAGE", devices.AFCS, 3040, 2112, "Autopilot", "PILOT Autopilot", { positions = { "OFF", "ENGAGE" } })

-- Flaps
F_14:definePotentiometer("PLT_FLAPS_LEVER", devices.FLAPS, 3044, 225, { 0, 1 }, "Flaps", "PILOT Flaps Lever")

-- Engine
F_14:defineToggleSwitch("PLT_ENGINE_FUEL_CUT_L", devices.ENGINE, 3128, 12300, "Engine", "PILOT Left Engine Fuel Cutoff") -- TODO: FIND ARG
F_14:defineToggleSwitch("PLT_ENGINE_FUEL_CUT_R", devices.ENGINE, 3129, 12301, "Engine", "PILOT Right Engine Fuel Cutoff") -- TODO: FIND ARG
F_14:define3PosTumb("PLT_THROTTLE_MODE", devices.ENGINE, 3045, 2104, "Engine", "PILOT Throttle Mode", { positions = { "MAN", "BOOST", "AUTO" } })
F_14:define3PosTumb("PLT_THROTTLE_TEMP", devices.ENGINE, 3047, 2103, "Engine", "PILOT Throttle Temp", { positions = { "COLD", "NORM", "HOT" } })
F_14:define3PosTumb("PLT_ANTI_ICE", devices.ENGINE, 3049, 941, "Engine", "PILOT Engine/Probe Anti-Ice", { positions = { "OFF", "AUTO", "ORIDE" } })
F_14:defineToggleSwitch("PLT_ENGINE_AIRSTART", devices.ENGINE, 3050, 2105, "Engine", "PILOT Engine Airstart", { positions = { "NORM", "ON" } })
F_14:define3PosTumb("PLT_ENGINE_CRANK", devices.ENGINE, 3051, 2102, "Engine", "PILOT Engine Crank", { positions = { "R", "OFF", "L" } })
F_14:defineToggleSwitch("PLT_ENGINE_MODE_L", devices.ENGINE, 3052, 16007, "Engine", "PILOT Left Engine Mode", { positions = { "PRI", "SEC" } })
F_14:defineToggleSwitch("PLT_ENGINE_MODE_R", devices.ENGINE, 3053, 16008, "Engine", "PILOT Right Engine Mode", { positions = { "PRI", "SEC" } })
F_14:defineToggleSwitch("PLT_ASY_THRUST_LIMIT_COVER", devices.ENGINE, 3055, 16005, "Engine", "PILOT Asymmetric Thrust Limiter Cover", { positions = CommonPositions.COVER })
F_14:defineToggleSwitch("PLT_ASY_THRUST_LIMIT", devices.ENGINE, 3054, 16006, "Engine", "PILOT Asymmetric Thrust Limiter", { positions = { "ON", "OFF" } })

-- Fuel System
F_14:defineToggleSwitch("PLT_FUEL_SHUTOFF_R", devices.FUELSYSTEM, 3061, 1044, "Fuel System", "PILOT Fuel Shutoff - Right")
F_14:defineToggleSwitch("PLT_FUEL_SHUTOFF_L", devices.FUELSYSTEM, 3062, 15081, "Fuel System", "PILOT Fuel Shutoff - Left")
F_14:defineToggleSwitch("PLT_FUEL_FEED_COVER", devices.FUELSYSTEM, 3064, 1094, "Fuel System", "PILOT Fuel Feed Cover", { positions = CommonPositions.COVER })
F_14:define3PosTumb("PLT_FUEL_FEED", devices.FUELSYSTEM, 3065, 1095, "Fuel System", "PILOT Fuel Feed", { positions = { "AFT", "NORM", "FWD" } })
F_14:define3PosTumb("PLT_FUEL_WING_EXT_TRANS", devices.FUELSYSTEM, 3066, 1001, "Fuel System", "PILOT Fuel Wing/Ext Trans", { positions = { "OFF", "AUTO", "ORIDE" } })
F_14:defineToggleSwitch("PLT_FUEL_DUMP", devices.FUELSYSTEM, 3067, 1074, "Fuel System", "PILOT Fuel Dump", { positions = { "OFF", "DUMP" } })
F_14:define3PosTumb("PLT_REFUEL_PROBE", devices.FUELSYSTEM, 3068, 1073, "Fuel System", "PILOT Refuel Probe", { positions = { "RET", "EXT (FUS)", "EXT (ALL)" } })
F_14:define3PosTumb("PLT_FUEL_QUANT_SEL", devices.FUELSYSTEM, 3063, 1076, "Fuel System", "PILOT Fuel Quantity Selector", { positions = { "EXT", "FEED", "WING" } })
F_14:defineRotary("PLT_BINGO_FUEL_KNOB", devices.FUELSYSTEM, 3069, 1050, "Fuel System", "PILOT BINGO Fuel Level Knob")

-- Electrics
F_14:define3PosTumb("PLT_L_GEN_SW", devices.ELECTRICS, 3009, 937, "Electrics", "PILOT Left Generator Switch", { positions = { "TEST", "OFF/RESET", "NORM" } })
F_14:define3PosTumb("PLT_R_GEN_SW", devices.ELECTRICS, 3010, 936, "Electrics", "PILOT Right Generator Switch", { positions = { "TEST", "OFF/RESET", "NORM" } })
F_14:defineToggleSwitch("PLT_EMERG_GEN_COVER", devices.ELECTRICS, 3011, 927, "Electrics", "PILOT Emergency Generator Switch Cover", { positions = CommonPositions.COVER })
F_14:defineToggleSwitch("PLT_EMERG_GEN_SW", devices.ELECTRICS, 3012, 926, "Electrics", "PILOT Emergency Generator Switch", { positions = { "OFF/RESET", "NORM" } })

-- Cockpit Mechanics
F_14:defineToggleSwitch("PLT_CANOPY_JETT", devices.COCKPITMECHANICS, 3184, 224, "Cockpit Mechanics", "PILOT Canopy Jettison")
F_14:defineToggleSwitch("RIO_CANOPY_JETT", devices.COCKPITMECHANICS, 3760, 2051, "Cockpit Mechanics", "RIO Canopy Jettison")
F_14:defineToggleSwitch("RIO_EJECT_CMD", devices.COCKPITMECHANICS, 3185, 2049, "Cockpit Mechanics", "RIO Ejection CMD Lever")
F_14:defineToggleSwitch("PLT_EJECT_SEAT_SAFE", devices.COCKPITMECHANICS, 3186, 404, "Cockpit Mechanics", "PILOT Ejection Seat Safety")
F_14:defineToggleSwitch("RIO_EJECT_SEAT_SAFE", devices.COCKPITMECHANICS, 3187, 498, "Cockpit Mechanics", "RIO Ejection Seat Safety")
F_14:defineToggleSwitch("RIO_STORAGE_BOX", devices.COCKPITMECHANICS, 3612, 122, "Cockpit Mechanics", "RIO Storage Box")

-- Enivornment Control
F_14:defineToggleSwitch("PLT_OXY_ON", devices.COCKPITMECHANICS, 3190, 8114, "Enivornment Control", "PILOT Oxygen On")
F_14:defineToggleSwitch("RIO_OXY_ON", devices.COCKPITMECHANICS, 3191, 119, "Enivornment Control", "RIO Oxygen On")
F_14:defineToggleSwitch("PLT_CABIN_PRESS_DUMP", devices.COCKPITMECHANICS, 3192, 939, "Enivornment Control", "PILOT Cabin Pressure", { positions = { "NORM", "DUMP" } })
F_14:definePushButton("PLT_AIR_SOURCE_RAM", devices.COCKPITMECHANICS, 3193, 929, "Enivornment Control", "PILOT Air Source Ram")
F_14:definePushButton("PLT_AIR_SOURCE_OFF", devices.COCKPITMECHANICS, 3194, 933, "Enivornment Control", "PILOT Air Source Off")
F_14:definePushButton("PLT_AIR_SOURCE_L", devices.COCKPITMECHANICS, 3195, 930, "Enivornment Control", "PILOT Air Left Engine")
F_14:definePushButton("PLT_AIR_SOURCE_R", devices.COCKPITMECHANICS, 3196, 931, "Enivornment Control", "PILOT Air Right Engine")
F_14:definePushButton("PLT_AIR_SOURCE_BOTH", devices.COCKPITMECHANICS, 3197, 932, "Enivornment Control", "PILOT Air Both Engines")
F_14:define3PosTumb("PLT_WINDSHIELD_AIR", devices.COCKPITMECHANICS, 3647, 942, "Enivornment Control", "PILOT Wind Shield Air", { positions = { "OFF", "AIR", "RAIN REPEL" } })
F_14:defineMultipositionSwitch("PLT_TEMP", devices.COCKPITMECHANICS, 3648, 950, 9, 0.125, "Enivornment Control", "PILOT Cabin Temperature Switch", { positions = ROLLER_POSITIONS })
F_14:defineToggleSwitch("PLT_TEMP_AUTO_MAN", devices.COCKPITMECHANICS, 3649, 940, "Enivornment Control", "PILOT Temperature", { positions = { "AUTO", "MAN" } })
F_14:defineToggleSwitch("PLT_RAM_AIR", devices.COCKPITMECHANICS, 3650, 938, "Enivornment Control", "PILOT Ram Air", { positions = { "DECR", "INCR" } })

-- BIT Panel
F_14:defineMultipositionSwitchWithCycle("PLT_BIT_SWITCH", devices.BITPANEL, 3076, 934, 11, 1 / 11, true, "BIT Panel", "PILOT Master Test Selector (rotate)", { positions = { "OFF", "LTS", "FIRE DET/EXT", "INST", "OBC", "EMERG GEN", "WG SWP", "FLTGR DW", "FLTGR UP", "D/L RAD", "STICK SW" } })
F_14:defineToggleSwitch("PLT_BIT_SWITCH_PUSH", devices.BITPANEL, 3077, 15098, "BIT Panel", "PILOT Master Test Selector (pull)")

-- Light Panel
F_14:defineToggleSwitch("PLT_HOOK_BYPASS", devices.AOASYSTEM, 3211, 915, "Light Panel", "PILOT Hook Bypass", { positions = { "CARRIER", "FIELD" } })
F_14:defineToggleSwitch("PLT_TAXI_LIGHT", devices.COCKPITMECHANICS, 3171, 918, "Light Panel", "PILOT Taxi Light")
F_14:define3PosTumb("PLT_FLOOD_LIGHT_RED", devices.COCKPITMECHANICS, 3172, 924, "Light Panel", "PILOT Red Flood Light", { positions = { "DIM", "MED", "BRT" } })
F_14:define3PosTumb("PLT_FLOOD_LIGHT_WH", devices.COCKPITMECHANICS, 3173, 921, "Light Panel", "PILOT White Flood Light", { positions = { "DIM", "OFF", "BRT" } })
F_14:define3PosTumb("PLT_POS_LIGHT_WING", devices.COCKPITMECHANICS, 3174, 913, "Light Panel", "PILOT Position Lights Wings", { positions = { "DIM", "OFF", "BRT" } })
F_14:define3PosTumb("PLT_POS_LIGHT_TAIL", devices.COCKPITMECHANICS, 3175, 916, "Light Panel", "PILOT Position Lights Tail", { positions = { "DIM", "OFF", "BRT" } })
F_14:defineToggleSwitch("PLT_POS_LIGHT_FLASH", devices.COCKPITMECHANICS, 3176, 919, "Light Panel", "PILOT Position Lights Flash", { positions = { "STEADY", "FLASH" } })
F_14:defineToggleSwitch("PLT_ANTICOL_LIGHT", devices.COCKPITMECHANICS, 3177, 923, "Light Panel", "PILOT Anti-Collision Lights")
F_14:defineMultipositionSwitch("PLT_LIGHT_INTENT_ACM", devices.COCKPITMECHANICS, 3178, 15005, 9, 0.125, "Light Panel", "PILOT ACM Panel Light Intensity", { positions = ROLLER_POSITIONS })
F_14:defineMultipositionSwitch("PLT_LIGHT_INTENT_INDEXER", devices.AOASYSTEM, 3212, 15006, 9, 0.125, "Light Panel", "PILOT AoA Indexer Light Intensity", { positions = ROLLER_POSITIONS })
F_14:defineMultipositionSwitch("PLT_LIGHT_INTENT_INSTRUMENT", devices.COCKPITMECHANICS, 3179, 15007, 9, 0.125, "Light Panel", "PILOT Instrument Light Intensity", { positions = ROLLER_POSITIONS })
F_14:defineMultipositionSwitch("PLT_LIGHT_INTENT_CONSOLE", devices.COCKPITMECHANICS, 3180, 15008, 9, 0.125, "Light Panel", "PILOT Console Light Intensity", { positions = ROLLER_POSITIONS })
F_14:defineMultipositionSwitch("PLT_LIGHT_INTENT_FORMATION", devices.COCKPITMECHANICS, 3181, 15009, 9, 0.125, "Light Panel", "PILOT Formation Light Intensity", { positions = ROLLER_POSITIONS })

-- Light panel RIO
F_14:define3PosTumb("RIO_FLOOD_LIGHT_RED", devices.COCKPITMECHANICS, 3706, 194, "Light Panel", "RIO Red Flood Light", { positions = { "DEM", "MED", "BRT" } })
F_14:define3PosTumb("RIO_FLOOD_LIGHT_WH", devices.COCKPITMECHANICS, 3707, 159, "Light Panel", "RIO White Flood Light", { positions = { "DEM", "MED", "BRT" } })
F_14:defineMultipositionSwitch("RIO_LIGHT_INTENT_INSTRUMENT", devices.COCKPITMECHANICS, 3708, 193, 9, 0.125, "Light Panel", "RIO Instrument Light Intensity", { positions = ROLLER_POSITIONS })
F_14:defineMultipositionSwitch("RIO_LIGHT_INTENT_CONSOLE", devices.COCKPITMECHANICS, 3709, 192, 9, 0.125, "Light Panel", "RIO Console Light Intensity", { positions = ROLLER_POSITIONS })

-- DISPLAY Panel: Power
F_14:defineToggleSwitch("PLT_VDI_PW_SW", devices.VDI, 3214, 1010, "Display", "PILOT VDI Power On/Off")
F_14:defineToggleSwitch("PLT_HUD_PW_SW", devices.HUD, 3213, 1009, "Display", "PILOT HUD Power On/Off")
F_14:defineToggleSwitch("PLT_HSD_PW_SW", devices.HSD, 3215, 1008, "Display", "PILOT HSD/ECMD Power On/Off")

-- DISPLAY Panel: Steer CMD
F_14:definePushButton("PLT_NAV_STEER_TACAN", devices.NAV_INTERFACE, 3314, 1002, "Display", "PILOT Navigation Steer Commands: TACAN")
F_14:definePushButton("PLT_NAV_STEER_DEST", devices.NAV_INTERFACE, 3315, 1003, "Display", "PILOT Navigation Steer Commands: Destination")
F_14:definePushButton("PLT_NAV_STEER_AWL", devices.NAV_INTERFACE, 3318, 1004, "Display", "PILOT Navigation Steer Commands: AWL PCD")
F_14:definePushButton("PLT_NAV_STEER_VECTOR", devices.NAV_INTERFACE, 3316, 1005, "Display", "PILOT Navigation Steer Commands: Vector")
F_14:definePushButton("PLT_NAV_STEER_MAN", devices.NAV_INTERFACE, 3317, 1006, "Display", "PILOT Navigation Steer Commands: Manual")

-- DISPLAY Panel: HSD
F_14:define3PosTumb("PLT_HSD_DIS_MODE", devices.HSD, 3235, 1016, "Display", "PILOT HSD Display Mode", { positions = { "ECM", "TID", "NAV" } })
F_14:defineToggleSwitch("PLT_HSD_ECM_OVER", devices.HSD, 3239, 1017, "Display", "PILOT HSD ECM Override", { positions = { "OFF", "ORIDE" } })

-- HSD
F_14:defineRotary("PLT_HSD_KNOB_HDG", devices.HSD, 3241, 1039, "HSD", "PILOT HSD Selected Heading")
F_14:defineRotary("PLT_HSD_KNOB_CRS", devices.HSD, 3242, 1040, "HSD", "PILOT HSD Selected Course")
F_14:definePotentiometer("PLT_HSD_BRIGHT", devices.HSD, 3240, 1043, { 0, 1 }, "HSD", "PILOT HSD Brightness")
F_14:definePushButton("PLT_HSD_TEST", devices.HSD, 3243, 1041, "HSD", "PILOT HSD Test")

-- ECMD
F_14:definePotentiometer("RIO_ECMD_BRIGHT", devices.ECMD, 3245, 2023, { 0, 1 }, "ECMD", "RIO ECMD Brightness")
F_14:definePushButton("RIO_ECMD_TEST", devices.ECMD, 3246, 2024, "ECMD", "RIO ECMD Test")
F_14:defineToggleSwitch("RIO_ECM_MODE", devices.ECMD, 3247, 4102, "ECMD", "RIO ECM Display Mode", { positions = { "NAV", "ECM" } })
F_14:define3PosTumb("RIO_ECM_OVERRIDE", devices.ECMD, 3248, 4101, "ECMD", "RIO ECM Display Override", { positions = { "OFF", "ML/AI", "ML" } })
F_14:define3PosTumb("RIO_ECM_CORR", devices.ECMD, 3249, 4100, "ECMD", "RIO ECM Display Corr", { positions = { "OFF", "ML", "MA/ML" } })
F_14:define3PosTumb("RIO_ECM_ADF", devices.ECMD, 3250, 4103, "ECMD", "RIO ECM Display Data/ADF", { positions = { "OFF", "DATA", "BOTH" } })

-- TACAN Pilot Panel
F_14:defineToggleSwitch("PLT_TACAN_CMD_BUTTON", devices.TACAN, 3324, 292, "Volume Panel", "PILOT TACAN CMD Button")
F_14:defineToggleSwitch("RIO_TACAN_CMD_BUTTON", devices.TACAN, 3325, 135, "TACAN RIO", "RIO TACAN CMD Button")
F_14:defineMultipositionSwitch("PLT_TACAN_MODE", devices.TACAN, 3326, 2041, 5, 0.25, "TACAN PILOT", "PILOT TACAN Mode", { positions = { "OFF", "REC", "T/R", "A/A", "BCN" } })
F_14:definePotentiometer("PLT_TACAN_VOLUME", devices.TACAN, 3328, 2036, { 0, 1 }, "TACAN PILOT", "PILOT TACAN Volume")
F_14:defineModuleDefaultToggleSwitch("PLT_TACAN_MODE_NORMAL_INV", devices.TACAN, 3335, 2042, "TACAN PILOT", "PILOT TACAN Mode", { positions = { "NORMAL", "INVERSE" } })
F_14:defineModuleDefaultToggleSwitch("PLT_TACAN_CHANNEL", devices.TACAN, 3336, 2043, "TACAN PILOT", "PILOT TACAN Channel", { positions = { "X", "Y" } })
F_14:definePushButton("PLT_TACAN_BIT", devices.TACAN, 3334, 2115, "TACAN PILOT", "PILOT TACAN Bit")
F_14:defineMultipositionSwitch("PLT_TACAN_DIAL_TENS", devices.TACAN, 3330, 8888, 13, 1 / 12, "TACAN PILOT", "PILOT TACAN Channel Wheel (Tens)", { positions = { "00", "01", "02", "03", "04", "05", "06", "07", "08", "09", "10", "11", "12" } })
F_14:defineMultipositionSwitch("PLT_TACAN_DIAL_ONES", devices.TACAN, 3332, 8889, 10, 1 / 9, "TACAN PILOT", "PILOT TACAN Channel Lever (Ones)", { positions = ZERO_TO_NINE })

-- TACAN RIO Panel
F_14:defineMultipositionSwitch("RIO_TACAN_MODE", devices.TACAN, 3338, 374, 5, 0.25, "TACAN RIO", "RIO TACAN Mode", { positions = { "OFF", "REC", "T/R", "A/A", "BCN" } })
F_14:definePotentiometer("RIO_TACAN_VOLUME", devices.TACAN, 3340, 375, { 0, 1 }, "TACAN RIO", "RIO TACAN Volume")
F_14:defineToggleSwitch("RIO_TACAN_MODE_NORMAL_INV", devices.TACAN, 3347, 373, "TACAN RIO", "RIO TACAN Mode", { positions = { "NORMAL", "INVERSE" } })
F_14:defineToggleSwitch("RIO_TACAN_CHANNEL", devices.TACAN, 3348, 372, "TACAN RIO", "RIO TACAN Channel", { positions = { "X", "Y" } })
F_14:definePushButton("RIO_TACAN_BIT", devices.TACAN, 3346, 371, "TACAN RIO", "RIO TACAN Bit")
F_14:defineMultipositionSwitch("RIO_TACAN_DIAL_TENS", devices.TACAN, 3342, 8891, 13, 1 / 12, "TACAN RIO", "RIO TACAN Channel Wheel (Tens)", { positions = { "00", "01", "02", "03", "04", "05", "06", "07", "08", "09", "10", "11", "12" } })
F_14:defineMultipositionSwitch("RIO_TACAN_DIAL_ONES", devices.TACAN, 3344, 8890, 10, 1 / 9, "TACAN RIO", "RIO TACAN Channel Lever (Ones)", { positions = ZERO_TO_NINE })

-- AN/ARA-63 Panel
F_14:defineToggleSwitch("PLT_ARA63_PW", devices.ILS, 3319, 910, "ANARA63 Panel", "PILOT AN/ARA-63 Power")
F_14:definePushButton("PLT_ARA63_BIT", devices.ILS, 3321, 911, "ANARA63 Panel", "PILOT AN/ARA-63 BIT Button")
F_14:defineMultipositionSwitchWithCycle("PLT_ARA63_CHAN", devices.ILS, 3322, 912, 20, 1 / 19, true, "ANARA63 Panel", "PILOT AN/ARA-63 Channel Knob", { positions = { "1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20" } })

-- Pilot TONE VOLUME Panel
F_14:definePotentiometer("PLT_ALR67_VOL", devices.ICS, 3395, 2040, { 0, 1 }, "Volume Panel", "PILOT ALR-67 Volume")
F_14:definePotentiometer("PLT_AIM9_VOL", devices.ICS, 3397, 2039, { 0, 1 }, "Volume Panel", "PILOT Sidewinder Volume")

-- ICS Pilot
F_14:definePotentiometer("PLT_ICS_VOL", devices.ICS, 3380, 2048, { 0, 1 }, "ICS", "PILOT ICS Volume")
F_14:defineMultipositionSwitch("PLT_ICS_AMP_SEL", devices.ICS, 3382, 2045, 3, 0.5, "ICS", "PILOT ICS Amplifier Selector", { positions = { "B/U", "NORM", "EMER" } })
F_14:define3PosTumb("PLT_ICS_FUNC_SEL", devices.ICS, 3383, 2044, "ICS", "PILOT ICS Function Selector")

-- ICS RIO
F_14:definePotentiometer("RIO_ICS_VOL", devices.ICS, 3387, 400, { 0, 1 }, "ICS", "RIO ICS Volume")
F_14:defineMultipositionSwitch("RIO_ICS_AMP_SEL", devices.ICS, 3389, 401, 3, 0.5, "ICS", "RIO ICS Amplifier Selector", { positions = { "B/U", "NORM", "EMER" } })
F_14:define3PosTumb("RIO_ICS_FUNC_SEL", devices.ICS, 3390, 402, "ICS", "RIO ICS Function Selector", { positions = { "COLD MIC", "HOT MIC", "RADIO OVERRIDE" } })
F_14:define3PosTumb("RIO_ICS_XMTR_SEL", devices.ICS, 3399, 381, "ICS", "RIO XMTR SEL Switch", { positions = { "UHF 2", "BOTH", "UHF 1" } })
F_14:define3PosTumb("RIO_ICS_UHF_LWR", devices.ICS, 3611, 380, "ICS", "RIO V/UHF 2 ANT Switch", { deprecated = { since = "0.11.6", description = "incorrect control definition", use_instead = "RIO_ICS_UHF_UPR_LWR" } })
F_14:define3PosTumb("RIO_ICS_KY_MODE", devices.ICS, 3610, 382, "ICS", "RIO KY MODE Switch", { positions = { "DP", "AUTO", "BB" } })

-- UHF ARC-159
F_14:defineMultipositionSwitch("PLT_UHF1_FREQ_MODE", devices.ARC159, 3375, 2033, 3, 0.5, "UHF 1", "PILOT UHF ARC-159 Freq Mode", { positions = { "PRESET", "MANUAL", "GUARD" } })
F_14:defineMultipositionSwitch("PLT_UHF1_FUNCTION", devices.ARC159, 3371, 2034, 4, 0.333333, "UHF 1", "PILOT UHF ARC-159 Function", { positions = { "OFF", "MAIN", "BOTH", "ADF" } })
F_14:defineMultipositionSwitchWithCycle("PLT_UHF1_PRESETS", devices.ARC159, 3373, 2032, 13, 1 / 12, true, "UHF 1", "PILOT UHF ARC-159 Preset Channel Selector") -- defineFixedStepTumb doesn't work here, but setstate doesn't work either
F_14:defineToggleSwitch("PLT_UHF1_SQUELCH", devices.ARC159, 3365, 2035, "UHF 1", "PILOT UHF ARC-159 Squelch Switch")
F_14:define3PosTumb("PLT_UHF1_110_DIAL", devices.ARC159, 3367, 2030, "UHF 1", "PILOT UHF ARC-159 100MHz & 10MHz Dial", { positions = { "DOWN", "OFF", "UP" } })
F_14:define3PosTumb("PLT_UHF1_1_DIAL", devices.ARC159, 3368, 2029, "UHF 1", "PILOT UHF ARC-159 1MHz Dial", { positions = { "DOWN", "OFF", "UP" } })
F_14:define3PosTumb("PLT_UHF1_01_DIAL", devices.ARC159, 3369, 2028, "UHF 1", "PILOT UHF ARC-159 0.1MHz Dial", { positions = { "DOWN", "OFF", "UP" } })
F_14:define3PosTumb("PLT_UHF1_025_DIAL", devices.ARC159, 3370, 2026, "UHF 1", "PILOT UHF ARC-159 0.025MHz Dial", { positions = { "DOWN", "OFF", "UP" } })
F_14:defineToggleSwitch("PLT_UHF1_SHOW_PRESET_FREQ", devices.ARC159, 3377, 8115, "UHF 1", "PILOT UHF ARC-159 Show Preset Frequency")
F_14:definePotentiometer("PLT_UHF1_VOL", devices.ARC159, 3359, 2031, { 0, 1 }, "UHF 1", "PILOT UHF ARC-159 Volume")
F_14:definePotentiometer("RIO_UHF1_VOL", devices.ARC159, 3361, 383, { 0, 1 }, "UHF 1", "RIO UHF ARC-159 Volume")
F_14:definePotentiometer("PLT_UHF1_BRIGHTNESS", devices.ARC159, 3363, 2027, { 0, 1 }, "UHF 1", "PILOT UHF ARC-159 Display Brightness")
F_14:definePushButton("PLT_UHF1_LOAD", devices.ARC159, 3378, 16009, "UHF 1", "PILOT UHF ARC-159 Load")
F_14:definePushButton("PLT_UHF1_TONE", devices.ARC159, 3379, 16010, "UHF 1", "PILOT UHF ARC-159 Tone")

--- Gets an integer segment of the radio frequency
--- @param device_id integer the dcs device id
--- @param range integer[] a length-2 array containing the substring start and end indices to use
--- @return integer
local function getArc159RadioFrequencySegment(device_id, range)
	--225000288
	-- 65000056
	local arc_159 = GetDevice(device_id)

	if arc_159 == nil then
		return 0
	end

	local freq = tostring(arc_159:get_frequency())
	if freq == "nan" then
		return 0
	end
	freq = string.sub(freq, range[1], range[2])
	return tonumber(freq) or 0
end

local function getARC159_High_Frequency()
	return getArc159RadioFrequencySegment(3, { 1, 3 })
end

local function getARC159_Decimal_DIAL3_Frequency()
	return getArc159RadioFrequencySegment(3, { 4, 4 })
end

local function getARC159_Decimal_DIAL4_Frequency()
	return getArc159RadioFrequencySegment(3, { 5, 6 })
end

F_14:defineIntegerFromGetter("PLT_UHF_DIAL4_FREQ", getARC159_Decimal_DIAL4_Frequency, 100, "UHF 1", "PILOT Dial 4 ARC-159 Frequency")
F_14:defineIntegerFromGetter("PLT_UHF_DIAL3_FREQ", getARC159_Decimal_DIAL3_Frequency, 10, "UHF 1", "PILOT Dial 3 ARC-159 Frequency")
F_14:defineIntegerFromGetter("PLT_UHF_HIGH_FREQ", getARC159_High_Frequency, 400, "UHF 1", "PILOT High ARC-159 Frequency")

-- VHF/UHF ARC-182 ("V/UHF 2")
F_14:defineMultipositionSwitch("RIO_VUHF_FREQ_MODE", devices.ARC182, 3417, 353, 6, 0.2, "VUHF", "RIO VHF/UHF ARC-182 Frequency Mode", { positions = { "243", "MAN", "G", "PRESET", "READ", "LOAD" } })
F_14:defineMultipositionSwitch("RIO_VUHF_MODE", devices.ARC182, 3413, 358, 5, 0.25, "VUHF", "RIO VHF/UHF ARC-182 MODE", { positions = { "OFF", "T/R", "T/R&G", "DF", "TEST" } })
F_14:defineMultipositionSwitchWithCycle("RIO_VUHF_PRESETS", devices.ARC182, 3415, 352, 13, 1 / 12, true, "VUHF", "RIO VHF/UHF ARC-182 Preset Channel Selector") -- defineFixedStepTumb doesn't work here, but setstate doesn't work either
F_14:defineToggleSwitch("RIO_VUHF_FM_AM", devices.ARC182, 3419, 359, "VUHF", "RIO VHF/UHF ARC-182 FM/AM Switch")
F_14:defineToggleSwitch("RIO_VUHF_SQUELCH", devices.ARC182, 3407, 351, "VUHF", "RIO VHF/UHF ARC-182 Squelch Switch")
F_14:define3PosTumb("RIO_VUHF_110_DIAL", devices.ARC182, 3409, 354, "VUHF", "RIO VUHF ARC-182 100MHz & 10MHz Dial", { positions = { "DOWN", "OFF", "UP" } })
F_14:define3PosTumb("RIO_VUHF_1_DIAL", devices.ARC182, 3410, 355, "VUHF", "RIO VUHF ARC-182 1MHz Dial", { positions = { "DOWN", "OFF", "UP" } })
F_14:define3PosTumb("RIO_VUHF_01_DIAL", devices.ARC182, 3411, 356, "VUHF", "RIO VUHF ARC-182 0.1MHz Dial", { positions = { "DOWN", "OFF", "UP" } })
F_14:define3PosTumb("RIO_VUHF_025_DIAL", devices.ARC182, 3412, 357, "VUHF", "RIO VUHF ARC-182 0.025MHz Dial", { positions = { "DOWN", "OFF", "UP" } })
F_14:definePotentiometer("RIO_VUHF_VOL", devices.ARC182, 3401, 350, { 0, 1 }, "VUHF", "RIO VUHF ARC-182 Volume")
F_14:definePotentiometer("PLT_VUHF_VOL", devices.ARC182, 3403, 2038, { 0, 1 }, "Volume Panel", "PILOT VUHF ARC-182 Volume")
F_14:definePotentiometer("RIO_VUHF_BRIGHTNESS", devices.ARC182, 3405, 360, { 0, 1 }, "VUHF", "RIO VUHF ARC-182 Display Brightness")

--- Gets an integer segment of the radio frequency
--- @param device_id integer the dcs device id
--- @param len_8_range integer[] a length-2 array containing the substring start and end indices to use if the frequency is 8 digits long
--- @param len_9_range integer[] a length-2 array containing the substring start and end indices to use if the frequency is 9 digits long
--- @return integer
local function getArc182RadioFrequencySegment(device_id, len_8_range, len_9_range)
	--225000288
	-- 65000056
	local arc_182 = GetDevice(device_id)

	if arc_182 == nil then
		return 0
	end

	local freq = tostring(arc_182:get_frequency())
	if freq == "nan" then
		return 0
	end
	if string.len(freq) == 8 then
		freq = string.sub(freq, len_8_range[1], len_8_range[2])
	else
		freq = string.sub(freq, len_9_range[1], len_9_range[2])
	end
	return tonumber(freq) or 0
end

local function getARC182_High_Frequency()
	return getArc182RadioFrequencySegment(4, { 1, 2 }, { 1, 3 })
end

local function getARC182_Decimal_DIAL3_Frequency()
	return getArc182RadioFrequencySegment(4, { 3, 3 }, { 4, 4 })
end

local function getARC182_Decimal_DIAL4_Frequency()
	return getArc182RadioFrequencySegment(4, { 4, 5 }, { 5, 6 })
end

F_14:defineIntegerFromGetter("RIO_VUHF_DIAL4_FREQ", getARC182_Decimal_DIAL4_Frequency, 100, "VUHF", "RIO Dial 4 ARC-182 Frequency")
F_14:defineIntegerFromGetter("RIO_VUHF_DIAL3_FREQ", getARC182_Decimal_DIAL3_Frequency, 10, "VUHF", "RIO Dial 3 ARC-182 Frequency")
F_14:defineIntegerFromGetter("RIO_VUHF_HIGH_FREQ", getARC182_High_Frequency, 400, "VUHF", "RIO High ARC-182 Frequency")

-- KY-28
F_14:defineTumb("RIO_KY28_POWER", devices.ICS, 3423, 116, 0.5, { 0, 1 }, nil, false, "KY-28", "RIO KY-28 Power Mode", { positions = { "OFF", "C", "DELAY" } })
F_14:defineTumb("RIO_KY28_RADIO_SELECTOR", devices.ICS, 3425, 115, 0.5, { 0, 1 }, nil, false, "KY-28", "RIO KY-28 Radio Selector", { positions = { "RELAY", "RAD-2", "RAD-1" } })
F_14:defineToggleSwitch("RIO_KY28_FLIPCOVER", devices.ICS, 3608, 150, "KY-28", "RIO KY-28 ZEROIZE Cover", { positions = CommonPositions.COVER })
F_14:defineToggleSwitch("RIO_KY28_ZEROIZE", devices.ICS, 3427, 361, "KY-28", "RIO KY-28 ZEROIZE")

-- UHF/VHF/UHF Pilot/RIO Remote Display
F_14:definePotentiometer("PLT_UHF_REMOTE_BRIGHTNESS", devices.ARC159, 3350, 1031, { 0, 1 }, "UHF 1", "PILOT UHF ARC-159 Remote Display Brightness")
F_14:definePotentiometer("RIO_UHF_REMOTE_BRIGHTNESS", devices.ARC159, 3353, 406, { 0, 1 }, "UHF 1", "RIO UHF ARC-159 Remote Display Brightness")
F_14:definePotentiometer("PLT_VUHF_REMOTE_BRIGHTNESS", devices.ARC182, 3356, 1030, { 0, 1 }, "VUHF", "PILOT VHF/UHF Radio Remote Display Brightness")
F_14:defineToggleSwitch("PLT_UHF_DISPLAY_TEST", devices.ARC159, 3352, 15004, "UHF 1", "PILOT UHF ARC-159 Radio Remote Display Test")
F_14:defineToggleSwitch("RIO_UHF_DISPLAY_TEST", devices.ARC159, 3355, 405, "UHF 1", "RIO UHF ARC-159 Radio Remote Display Test")
F_14:defineToggleSwitch("PLT_VUHF_DISPLAY_TEST", devices.ARC182, 3358, 15003, "VUHF", "PILOT VHF/UHF ARC-182 Radio Remote Display Test")

-- DECM Panel
F_14:defineMultipositionSwitch("RIO_DECM_PW_MODE", devices.DECM, 3252, 151, 6, 0.2, "DECM Panel", "RIO DECM ALQ-100 Power/Mode", { positions = { "OFF", "TEST STBY", "TEST HOLD 3 SEC", "TEST ACT", "REC", "RPT" } })
F_14:definePotentiometer("RIO_DECM_VOL", devices.RWR_INTERFACE, 3253, 9950, { 0, 1 }, "DECM Panel", "RIO DECM ALQ-100 Volume")

-- RWR Control Panel ALR-67
F_14:definePotentiometer("PLT_RWR_BRIGHT", devices.RWR, 3262, 16011, { 0, 1 }, "RWR Control Panel", "PILOT AN/ALR-67 Display Brightness")
F_14:definePotentiometer("RIO_RWR_BRIGHT", devices.RWR, 3263, 376, { 0, 1 }, "RWR Control Panel", "RIO AN/ALR-67 Display Brightness")
F_14:defineMultipositionSwitch("RIO_RWR_DIS_TYP", devices.RWR, 3257, 2136, 5, 0.25, "DECM Panel", "RIO AN/ALR-67 Display Type", { positions = { "NORM", "AI", "AAA", "UNK", "FRIEND" } })
F_14:define3PosTumb("RIO_RWR_MODE", devices.RWR, 3256, 2137, "DECM Panel", "RIO AN/ALR-67 Mode", { positions = { "LMT", "OFF", "OFST" } })
F_14:define3PosTumb("RIO_RWR_TEST", devices.RWR, 3261, 2140, "DECM Panel", "RIO AN/ALR-67 Mode", { positions = { "BIT", "OFF", "SPL" } })
F_14:defineToggleSwitch("RIO_RWR_PW", devices.RWR, 3259, 2139, "DECM Panel", "RIO AN/ALR-67 Power")
F_14:definePotentiometer("RIO_RWR_VOL", devices.RWR, 3254, 2138, { 0, 1 }, "DECM Panel", "RIO AN/ALR-67 Volume")

-- AN/ALE-39 Mode Panel
F_14:define3PosTumb("RIO_CMDS_PW", devices.COUNTERMEASURES, 3267, 390, "CMDS", "RIO AN/ALE-37 Power/Mode", { positions = { "OFF", "MAN", "AUTO (CHAFF)/MAN" } })
F_14:define3PosTumb("RIO_CMDS_DISP_CHAFF", devices.COUNTERMEASURES, 3269, 389, "CMDS", "RIO AN/ALE-37 Chaff Dispense", { positions = { "SGL", "STBY", "PRGM" } })
F_14:define3PosTumb("RIO_CMDS_DISP_FLAR", devices.COUNTERMEASURES, 3270, 388, "CMDS", "RIO AN/ALE-37 Flare Dispense", { positions = { "SGL", "STBY", "PRGM" } })
F_14:define3PosTumb("RIO_CMDS_DISP_JAMMER", devices.COUNTERMEASURES, 3271, 387, "CMDS", "RIO AN/ALE-37 Jammer Dispense", { positions = { "SGL", "STBY", "PRGM" } })
F_14:define3PosTumb("RIO_CMDS_FLAREMODE", devices.COUNTERMEASURES, 3273, 398, "CMDS", "RIO AN/ALE-37 Flare Mode", { positions = { "PILOT", "NORM", "MULTI" } })
F_14:definePushButton("RIO_CMDS_FLARE_SALVO", devices.COUNTERMEASURES, 3272, 391, "CMDS", "RIO AN/ALE-37 Flare Salvo")
F_14:definePotentiometer("RIO_CMDS_COUNT_CHAFF", devices.COUNTERMEASURES, 3275, 386, { 0, 1 }, "CMDS", "AN/ALE-37 Chaff Counter")
F_14:definePotentiometer("RIO_CMDS_COUNT_FLARE", devices.COUNTERMEASURES, 3277, 385, { 0, 1 }, "CMDS", "AN/ALE-37 Flare Counter")
F_14:definePotentiometer("RIO_CMDS_COUNT_JAMMER", devices.COUNTERMEASURES, 3279, 399, { 0, 1 }, "CMDS", "AN/ALE-37 Jammer Counter")

-- AN/ALE-39 Program Panel
F_14:defineMultipositionSwitch("RIO_CMDS_LOAD_TYP_L10", devices.COUNTERMEASURES, 3281, 206, 3, 0.5, "CMDS Program", "RIO AN/ALE-37 L10 Load Type", { positions = { "C", "J", "F" } })
F_14:defineMultipositionSwitch("RIO_CMDS_LOAD_TYP_L20", devices.COUNTERMEASURES, 3283, 207, 3, 0.5, "CMDS Program", "RIO AN/ALE-37 L20 Load Type", { positions = { "C", "J", "F" } })
F_14:defineMultipositionSwitch("RIO_CMDS_LOAD_TYP_R10", devices.COUNTERMEASURES, 3285, 209, 3, 0.5, "CMDS Program", "RIO AN/ALE-37 R10 Load Type", { positions = { "C", "J", "F" } })
F_14:defineMultipositionSwitch("RIO_CMDS_LOAD_TYP_R20", devices.COUNTERMEASURES, 3287, 208, 3, 0.5, "CMDS Program", "RIO AN/ALE-37 R20 Load Type", { positions = { "C", "J", "F" } })
F_14:defineMultipositionSwitch("RIO_CMDS_CHAFF_BURST_QUAN", devices.COUNTERMEASURES, 3298, 214, 6, 0.2, "CMDS Program", "RIO Chaff Burst Quantity", { positions = { "1", "2", "3", "4", "C", "R" } })
F_14:defineMultipositionSwitch("RIO_CMDS_CHAFF_BURST_INTER", devices.COUNTERMEASURES, 3300, 215, 6, 0.2, "CMDS Program", "RIO Chaff Burst Interval", { positions = { ".1", ".2", ".5", ".7", "1.0", "R" } })
F_14:defineMultipositionSwitch("RIO_CMDS_CHAFF_SALVO_QUAN", devices.COUNTERMEASURES, 3302, 203, 7, 1 / 6, "CMDS Program", "RIO Chaff Salvo Quantity", { positions = { "1", "2", "4", "6", "8", "10", "15" } })
F_14:defineMultipositionSwitch("RIO_CMDS_CHAFF_SALVO_INTER", devices.COUNTERMEASURES, 3304, 202, 5, 0.25, "CMDS Program", "RIO Chaff Salvo Interval", { positions = { "2", "4", "6", "8", "10" } })
F_14:defineMultipositionSwitch("RIO_CMDS_FLARE_QUAN", devices.COUNTERMEASURES, 3306, 205, 6, 0.2, "CMDS Program", "RIO Flare Quantity", { positions = { "2", "3", "4", "6", "8", "10" } })
F_14:defineMultipositionSwitch("RIO_CMDS_FLARE_INTER", devices.COUNTERMEASURES, 3308, 210, 5, 0.25, "CMDS Program", "RIO Flare Interval", { positions = { "2", "4", "6", "8", "10" } })
F_14:defineMultipositionSwitch("RIO_CMDS_JAMM_QUAN", devices.COUNTERMEASURES, 3295, 204, 4, 1 / 3, "CMDS Program", "RIO AN/ALE-37 Jammer Quantity", { positions = { "1", "2", "3", "4" } })
F_14:defineMultipositionSwitch("RIO_CMDS_JAMM_INTER_UNIT", devices.COUNTERMEASURES, 3289, 211, 10, 1 / 9, "CMDS Program", "RIO Jammer Interval Units", { positions = ZERO_TO_NINE })
F_14:defineMultipositionSwitch("RIO_CMDS_JAMM_INTER_10", devices.COUNTERMEASURES, 3291, 212, 10, 1 / 9, "CMDS Program", "RIO Jammer Interval Tens", { positions = ZERO_TO_NINE })
F_14:defineMultipositionSwitch("RIO_CMDS_JAMM_INTER_100", devices.COUNTERMEASURES, 3293, 213, 10, 1 / 9, "CMDS Program", "RIO Jammer Interval Hundreds", { positions = ZERO_TO_NINE })
F_14:definePushButton("RIO_CMDS_PROG_RESET", devices.COUNTERMEASURES, 3297, 216, "CMDS", "RIO AN/ALE-37 Programmer Reset")

-- INS
F_14:defineMultipositionSwitch("RIO_TID_MODE_NAV", devices.INS, 3106, 50, 7, 1 / 6, "INS", "RIO TID Navigation Mode", { positions = { "OFF", "ALIGN GND", "ALIGN CVA", "ALIGN CAT", "INS", "AM AHRS", "AM IMU" } })
F_14:defineMultipositionSwitch("RIO_TID_MODE_DEST", devices.NAV_INTERFACE, 3109, 51, 8, 1 / 7, "INS", "RIO TID Destination Mode", { positions = { "1", "2", "3", "FP", "IP", "ST", "HB", "MAN" } })

-- AHRS / Compass  (COMP Panel)
F_14:definePotentiometer("PLT_AHRS_HDG_KNOB", devices.AHRS, 3433, 904, { -1, 1 }, "AHRS", "PILOT Compass HDG Slave Knob")
F_14:definePushButton("PLT_AHRS_HDG_PUSH", devices.AHRS, 3432, 16014, "AHRS", "PILOT Compass HDG Slave Push")
F_14:define3PosTumb("PLT_AHRS_MODE", devices.AHRS, 3434, 905, "AHRS", "PILOT Compass Mode", { positions = { "COMP", "SLAVED", "DG" } })
F_14:defineModuleDefaultToggleSwitch("PLT_AHRS_HEMISPHERE", devices.AHRS, 3436, 906, "AHRS", "PILOT Compass N-S Hemisphere", { positions = { "N", "S" } })
F_14:definePotentiometer("PLT_AHRS_LAT", devices.AHRS, 3438, 909, { 0, 1 }, "AHRS", "PILOT Compass LAT Correction")

-- Spoiler Overrides
F_14:defineToggleSwitch("PLT_SPOIL_OVER_COVER_INBOARD", devices.ELECTRICS, 3428, 902, "Spoiler", "PILOT Inboard Spoiler Override Cover", { positions = CommonPositions.COVER })
F_14:defineToggleSwitch("PLT_SPOIL_OVER_COVER_OUTBOARD", devices.ELECTRICS, 3429, 903, "Spoiler", "PILOT Outboard Spoiler Override Cover", { positions = CommonPositions.COVER })
F_14:defineToggleSwitch("PLT_SPOIL_OVER_INBOARD", devices.ELECTRICS, 3430, 908, "Spoiler", "PILOT Inboard Spoiler Override", { positions = { "NORM", "ORIDE" } })
F_14:defineToggleSwitch("PLT_SPOIL_OVER_OUTBOARD", devices.ELECTRICS, 3431, 907, "Spoiler", "PILOT Outboard Spoiler Override", { positions = { "NORM", "ORIDE" } })

-- Gun Elevation
F_14:defineRotary("PLT_GUN_ELEV_ADJUST", devices.WEAPONS, 3131, 1000, "Gun", "PILOT Gun Elevation Lead Adjustment")
F_14:defineRotary("PLT_GUN_AMMU_COUNT_ADJUST", devices.WEAPONS, 3132, 1022, "Gun", "PILOT Gun Ammunition Counter Adjustment")

-- DISPLAY Panel
F_14:definePotentiometer("PLT_HUD_PITCH_BRIGHT", devices.HUD, 3223, 1007, { 0, 1 }, "Display", "PILOT HUD Pitch Ladder Brightness")
F_14:defineToggleSwitch("PLT_VDI_MODE_DISP", devices.VDI, 3224, 1019, "Display", "PILOT VDI Display Mode", { positions = { "NORM", "TV" } })
F_14:defineToggleSwitch("PLT_VDI_MODE_LAND", devices.VDI, 3225, 1018, "Display", "PILOT VDI Landing Mode", { positions = { "ACL", "ILS" } })
F_14:defineToggleSwitch("PLT_HUD_DECLUTTER", devices.HUD, 3226, 1021, "Display", "PILOT HUD De-clutter")
F_14:defineToggleSwitch("PLT_HUD_MODE_AWL", devices.HUD, 3227, 1020, "Display", "PILOT HUD AWL Mode", { positions = { "ACL", "ILS" } })
F_14:definePushButton("PLT_HUD_MODE_TAKEOFF", devices.HUD, 3216, 1015, "Display", "PILOT HUD Take-Off Mode")
F_14:definePushButton("PLT_HUD_MODE_CRUISE", devices.HUD, 3217, 1014, "Display", "PILOT HUD Cruise Mode")
F_14:definePushButton("PLT_HUD_MODE_A2A", devices.HUD, 3218, 1013, "Display", "PILOT HUD Air-to-Air Mode")
F_14:definePushButton("PLT_HUD_MODE_A2G", devices.HUD, 3219, 1012, "Display", "PILOT HUD Air-to-Ground Mode")
F_14:definePushButton("PLT_HUD_MODE_LAND", devices.HUD, 3220, 1011, "Display", "PILOT HUD Landing Mode")

-- Standby ADI
F_14:definePushButton("PLT_STDBYAI_UNCAGE", devices.STDBYAI, 3545, 1032, "Standby ADI", "PILOT Standby ADI Push to uncage")
F_14:defineRotary("PLT_STDBYAI_TRIM", devices.STDBYAI, 3546, 1042, "Standby ADI", "PILOT Standby ADI Knob")
F_14:definePushButton("RIO_STDBYAI_UNCAGE", devices.STDBYAI, 3547, 6155, "Standby ADI", "RIO Standby ADI Push to uncage")
F_14:defineRotary("RIO_STDBYAI_TRIM", devices.STDBYAI, 3548, 6156, "Standby ADI", "RIO Standby ADI Knob")
F_14:definePushButton("PLT_ACCEL_RESET", devices.ACCELEROMETER, 3488, 228, "Display", "PILOT Accelerometer Reset")

-- VDI & HUD Indicator Controls
F_14:defineToggleSwitch("PLT_HUD_FILTER", devices.HUD, 3228, 1033, "HUD", "PILOT HUD Filter")
F_14:definePotentiometer("PLT_HUD_TRIM", devices.HUD, 3229, 1034, { 0, 1 }, "HUD", "PILOT HUD TRIM")
F_14:definePotentiometer("PLT_VSDI_TRIM", devices.VDI, 3230, 1035, { 0, 1 }, "HUD", "PILOT VDI Trim")
F_14:definePotentiometer("PLT_VDI_CONTRAST", devices.VDI, 3231, 1038, { 0, 1 }, "HUD", "PILOT VDI Screen Contrast")
F_14:definePotentiometer("PLT_VSDI_BRIGHT", devices.VDI, 3232, 1036, { 0, 1 }, "HUD", "PILOT VDI Screen Brightness")
F_14:definePotentiometer("PLT_HUD_BRIGHT", devices.HUD, 3233, 1037, { 0, 1 }, "HUD", "PILOT HUD Brightness")

-- Under HUD / Master Arm / Gun/Weapons Panel
F_14:defineToggleSwitch("PLT_MASTER_ARM_COVER", devices.WEAPONS, 3135, 1046, "Weapons Panel", "PILOT Master Arm Cover", { positions = CommonPositions.COVER })
F_14:define3PosTumb("PLT_MASTER_ARM_SW", devices.WEAPONS, 3136, 1047, "Weapons Panel", "PILOT Master Arm Switch", { positions = { "ON", "OFF", "TNG" } })
F_14:defineToggleSwitch("PLT_ACM_COVER", devices.WEAPONS, 3133, 1049, "Weapons Panel", "PILOT ACM Cover", { positions = CommonPositions.COVER })
F_14:definePushButton("PLT_ACM_JETT", devices.WEAPONS, 3138, 1048, "Weapons Panel", "PILOT ACM Jettison")
F_14:definePushButton("PLT_MASTER_CAUTION_RESET", devices.WARNINGLIGHTS, 3056, 9199, "Weapons Panel", "PILOT Master Caution Reset")
F_14:definePushButton("PLT_GUN_RATE", devices.WEAPONS, 3130, 16000, "Weapons Panel", "PILOT Gun Rate")
F_14:definePushButton("PLT_SIDEWINDER_COOL", devices.WEAPONS, 3139, 16001, "Weapons Panel", "PILOT Sidewinder Cool")
F_14:definePushButton("PLT_MISSLE_PREP", devices.WEAPONS, 3140, 16002, "Weapons Panel", "PILOT Missile Prepare")
F_14:definePushButton("PLT_MISSLE_MODE", devices.WEAPONS, 3141, 16003, "Weapons Panel", "PILOT Missile Mode")
F_14:definePushButton("PLT_EMERG_STORE_JETT", devices.WEAPONS, 3142, 239, "Weapons Panel", "PILOT Emergency Stores Jettison")
F_14:defineRotary("PLT_CLOCK_WIND", devices.CLOCK, 3042, 1051, "Weapons Panel", "PILOT Clock Wind")
F_14:definePushButton("PLT_CLOCK_TIMER", devices.CLOCK, 3043, 1000, "Weapons Panel", "PILOT Clock Timer Start/Stop/Reset")
F_14:defineRotary("RIO_CLOCK_WIND", devices.CLOCK, 3710, 1052, "Weapons Panel", "RIO Clock Wind")
F_14:definePushButton("RIO_CLOCK_TIMER", devices.CLOCK, 3711, 1053, "Weapons Panel", "RIO Clock Timer Start/Stop/Reset")

-- RIO TID
F_14:defineMultipositionSwitch("RIO_TID_MODE", devices.TID, 3112, 2005, 4, 1 / 3, "TID", "RIO TID Mode", { positions = { "GND STAB", "A/C STAB", "ATTK", "TV" } })
F_14:defineTumb("RIO_TID_RANGE", devices.TID, 3113, 2006, 0.5, { -1, 1 }, nil, false, "TID", "RIO TID Range", { positions = { "25", "50", "100", "200", "400" } })
F_14:definePushButton("RIO_TID_NON_ATTK", devices.TID, 3114, 226, "TID", "RIO TID Non Attack")
F_14:definePushButton("RIO_TID_JAM_STROBE", devices.TID, 3115, 1118, "TID", "RIO TID Jam Strobe")
F_14:definePushButton("RIO_TID_DATA_LINK", devices.TID, 3116, 1117, "TID", "RIO TID Data Link")
F_14:definePushButton("RIO_TID_SYM_ELEM", devices.TID, 3117, 1116, "TID", "RIO TID Sym Elem")
F_14:definePushButton("RIO_TID_ALT_NUM", devices.TID, 3118, 1115, "TID", "RIO TID Alt Num")
F_14:definePushButton("RIO_TID_RID_DSBL", devices.TID, 3119, 2004, "TID", "RIO TID Reject Image Device disable")
F_14:definePushButton("RIO_TID_LAUNCH_ZONE", devices.TID, 3120, 2113, "TID", "RIO TID Launch Zone")
F_14:definePushButton("RIO_TID_VEL_VECTOR", devices.TID, 3121, 2114, "TID", "RIO TID Velocity Vector")
F_14:definePushButton("RIO_TID_CLSN", devices.TID, 3122, 52, "TID", "RIO TID Collision Steering")
F_14:definePushButton("RIO_TID_TRACKHOLD", devices.TID, 3123, 53, "TID", "RIO TID Track Hold")
F_14:definePotentiometer("RIO_TID_BRIGHT", devices.TID, 3124, 48, { 0, 1 }, "TID", "RIO TID Brightness")
F_14:definePotentiometer("RIO_TID_CONTRAST", devices.TID, 3125, 49, { 0, 1 }, "TID", "RIO TID Contrast")

-- RIO HCU
F_14:defineToggleSwitch("RIO_HCU_TCS", devices.HCU, 3096, 2007, "HCU", "RIO HCU TCS Mode")
F_14:defineToggleSwitch("RIO_HCU_RADAR", devices.HCU, 3097, 2008, "HCU", "RIO HCU Radar Mode")
F_14:defineToggleSwitch("RIO_HCU_DDD", devices.HCU, 3098, 2009, "HCU", "RIO HCU DDD Mode")
F_14:defineToggleSwitch("RIO_HCU_TID", devices.HCU, 3099, 6025, "HCU", "RIO HCU TID Mode")
F_14:define3PosTumb("RIO_HCU_TVIR_SW", devices.TCS, 3100, 6026, "HCU", "RIO HCU TV/IR Switch", { positions = { "OFF", "STBY", "IR/TV" } })
F_14:define3PosTumb("RIO_HCU_WCS", devices.RADAR, 3101, 2141, "HCU", "RIO HCU WCS Switch", { positions = { "OFF", "STBY", "WCS XMT" } })
F_14:definePushButton("RIO_HCU_PW_RESET", devices.RADAR, 3644, 2142, "HCU", "RIO HCU Power Reset")
F_14:definePushButton("RIO_HCU_LIGHT_TEST", devices.RADAR, 3645, 2144, "HCU", "RIO HCU Light Test")

-- RIO DDD
F_14:definePushButton("RIO_RADAR_5", devices.RADAR, 3450, 40, "DDD", "RIO Radar 5 NM")
F_14:definePushButton("RIO_RADAR_10", devices.RADAR, 3451, 41, "DDD", "RIO Radar 10 NM")
F_14:definePushButton("RIO_RADAR_20", devices.RADAR, 3452, 42, "DDD", "RIO Radar 20 NM")
F_14:definePushButton("RIO_RADAR_50", devices.RADAR, 3453, 43, "DDD", "RIO Radar 50 NM")
F_14:definePushButton("RIO_RADAR_100", devices.RADAR, 3454, 44, "DDD", "RIO Radar 100 NM")
F_14:definePushButton("RIO_RADAR_200", devices.RADAR, 3455, 45, "DDD", "RIO Radar 200 NM")
F_14:definePushButton("RIO_RADAR_PULSE", devices.RADAR, 3457, 10, "DDD", "RIO Radar Pulse Search")
F_14:definePushButton("RIO_RADAR_TWSMAN", devices.RADAR, 3458, 11, "DDD", "RIO Track While Scan Manual")
F_14:definePushButton("RIO_RADAR_TWSAUTO", devices.RADAR, 3459, 12, "DDD", "RIO Track While Scan Auto")
F_14:definePushButton("RIO_RADAR_RWS", devices.RADAR, 3460, 13, "DDD", "RIO Track While Scan")
F_14:definePushButton("RIO_RADAR_PDSRCH", devices.RADAR, 3461, 14, "DDD", "RIO Radar Pulse Doppler Search")
F_14:definePushButton("RIO_RADAR_PSTT", devices.RADAR, 3462, 15, "DDD", "RIO Radar Pulse Single Target Track")
F_14:definePushButton("RIO_RADAR_PDSTT", devices.RADAR, 3463, 9916, "DDD", "RIO Radar Pulse Doppler Target Track")
F_14:definePushButton("RIO_DDD_IFF", devices.RADAR, 3464, 17, "DDD", "RIO DDD Interrogate Friend or Foe")
F_14:definePushButton("RIO_DDD_IR", devices.RADAR, 3465, 18, "DDD", "RIO DDD Infrared")
F_14:definePushButton("RIO_DDD_RADAR", devices.RADAR, 3466, 19, "DDD", "RIO DDD Radar")
F_14:definePushButton("RIO_CCM_SPL", devices.RADAR, 3686, 1812, "DDD", "RIO CCM SPL")
F_14:definePushButton("RIO_CCM_ALT_DIFF", devices.RADAR, 3687, 1813, "DDD", "RIO CCM ALT DIFF")
F_14:definePushButton("RIO_CCM_VGS", devices.RADAR, 3688, 1814, "DDD", "RIO CCM VGS")
F_14:definePotentiometer("RIO_RADAR_IR_GAIN", devices.RADAR, 3473, 20, { 0, 1 }, "DDD", "RIO Radar IR Gain")
F_14:definePotentiometer("RIO_RADAR_IR_VOL", devices.RADAR, 3474, 21, { 0, 1 }, "DDD", "RIO Radar IR Volume")
F_14:definePotentiometer("RIO_RADAR_IR_THERESHOLD", devices.RADAR, 3475, 22, { 0, 1 }, "DDD", "RIO Radar IR Threshold")
F_14:definePotentiometer("RIO_DDD_BRIGHT", devices.RADAR, 3476, 23, { 0, 1 }, "DDD", "RIO DDD Brightness")
F_14:definePotentiometer("RIO_DDD_PULSE_VID", devices.RADAR, 3477, 24, { 0, 1 }, "DDD", "RIO DDD Pulse Video")
F_14:definePotentiometer("RIO_DDD_ERASE", devices.RADAR, 3478, 25, { 0, 1 }, "DDD", "RIO DDD Erase")
F_14:definePotentiometer("RIO_DDD_PULSE_GAIN", devices.RADAR, 3479, 26, { 0, 1 }, "DDD", "RIO Pulse Gain")
F_14:definePotentiometer("RIO_ACM_THERESHOLD", devices.RADAR, 3480, 27, { 0, 1 }, "DDD", "RIO ACM Threshold")
F_14:definePotentiometer("RIO_RADAR_JAMJET", devices.RADAR, 3481, 28, { 0, 1 }, "DDD", "RIO JAM/JET")
F_14:definePotentiometer("RIO_PD_THERESHOLD_CLUTTER", devices.RADAR, 3482, 29, { 0, 1 }, "DDD", "RIO PD Threshold Clutter")
F_14:definePotentiometer("RIO_PD_THERESHOLD_CLEAR", devices.RADAR, 3483, 30, { 0, 1 }, "DDD", "RIO PD Threshold Clear")
F_14:define3PosTumb("RIO_DDD_ASPECT", devices.RADAR, 3467, 34, "DDD", "RIO DDD Aspect", { positions = { "TAIL", "BEAM", "NOSE" } })
F_14:define3PosTumb("RIO_DDD_VC_SCALE", devices.RADAR, 3468, 35, "DDD", "RIO DDD Closing Velocity Scale", { positions = { "VID", "NORM", "X4" } })
F_14:define3PosTumb("RIO_DDD_TGTS", devices.RADAR, 3469, 36, "DDD", "RIO DDD Target Size", { positions = { "LARGE", "SMALL", "NORM" } })
F_14:define3PosTumb("RIO_DDD_MLC", devices.RADAR, 3470, 37, "DDD", "RIO DDD Main Lobe Clutter Filter", { positions = { "OUT", "AUTO", "ON" } })
F_14:defineToggleSwitch("RIO_DDD_AGC", devices.RADAR, 3471, 38, "DDD", "RIO DDD Automatic Gain Control")
F_14:defineToggleSwitch("RIO_DDD_PARA_AMP", devices.RADAR, 3472, 3900, "DDD", "RIO DDD Parametric Amplifier")

-- RIO RADAR Panel
F_14:defineMultipositionSwitch("RIO_RADAR_ELE_BARS", devices.RADAR, 3442, 79, 4, 1 / 3, "Radar", "RIO Radar Elevation Scan", { positions = { "1", "2", "4", "8" } })
F_14:defineMultipositionSwitch("RIO_RADAR_AZI_SCAN", devices.RADAR, 3443, 80, 4, 1 / 3, "Radar", "RIO Radar Azimuth Scan", { positions = { "±10°", "±20°", "±40°", "±65°" } })
F_14:definePotentiometer("RIO_RADAR_ELE_CENTER", devices.RADAR, 3446, 81, { -1, 1 }, "Radar", "RIO Radar Elevation Center")
F_14:definePotentiometer("RIO_RADAR_AZI_CENTER", devices.RADAR, 3447, 82, { -1, 1 }, "Radar", "RIO Radar Azimuth Center")
F_14:defineToggleSwitch("RIO_RADAR_STABI", devices.RADAR, 3449, 83, "Radar", "RIO Radar Stabilize", { positions = { "OUT", "IN" } })
F_14:define3PosTumb("RIO_RADAR_VSL", devices.RADAR, 3448, 84, "Radar", "RIO Radar VSL Switch", { positions = { "LO", "OFF", "HI" } })

-- RIO TCS Controls
F_14:define3PosTumb("RIO_TCS_ACQ", devices.TCS, 3495, 87, "TCS", "RIO TCS Acquisition", { positions = { "AUTO", "MAN", "AUTO SRCH" } })
F_14:defineToggleSwitch("RIO_TCS_FOV", devices.TCS, 3494, 88, "TCS", "RIO TCS FOV", { positions = { "NAR", "WIDE" } })
F_14:define3PosTumb("RIO_TCS_SLAVE", devices.TCS, 3496, 89, "TCS", "RIO TCS Slave", { positions = { "TCS", "INDEP", "RDR" } })
F_14:define3PosTumb("RIO_RECORD_PW", devices.TCS, 3617, 90, "TCS", "RIO Record Power", { positions = { "OFF", "STBY", "ON" } })
F_14:defineMultipositionSwitch("RIO_RECORD_MODE", devices.TCS, 3618, 91, 5, 0.25, "TCS", "RIO Record Mode", { positions = { "HUD", "*", "ALL", "DD/TID", "TCS" } })
F_14:definePotentiometer("RIO_RECORD_RESET", devices.TCS, 3622, 16016, { 0, 1 }, "Radar", "RIO Record Reset")

local WEAPON_TYPE_POSITIONS = {
	"TURN",
	"TURN",
	"TURN",
	"TURN",
	"TURN",
	"TURN",
	"TURN",
	"TURN",
	"TURN",
	"OFF",
	"MK 81 H",
	"MK 81L",
	"MK 82 H",
	"MK 82 L",
	"MK 83 H",
	"MK 83 L",
	"MK 84",
	"LAU-10",
	"OFF",
	"CBU 59A",
	"CBU 59B",
	"CBU 59C",
	"MK 20A",
	"MK 20B",
	"MK 20C",
	"MK 45",
	"GBU-10",
	"GBU-12",
	"GBU-16",
	"GBU-24",
	"BDU-33",
	"TALD",
	"OFF",
	"SPARE",
	"SPARE",
	"SPARE",
	"TURN",
	"TURN",
	"TURN",
	"TURN",
	"TURN",
	"TURN",
	"BLANK",
	"TURN",
}

local JETTISON_TOGGLE_POSITIONS = { "SAFE", "SEL" }

-- RIO Armament Panel
F_14:defineMultipositionSwitch("RIO_WEAPON_TYPE", devices.WEAPONS, 3146, 59, 44, 1 / 43, "Armament Panel", "RIO Weapon Type Wheel", { positions = WEAPON_TYPE_POSITIONS })
F_14:defineMultipositionSwitch("RIO_WEAPON_INTER_10", devices.WEAPONS, 3148, 9960, 10, 1 / 9, "Armament Panel", "RIO Weapon Interval x10ms", { positions = ZERO_TO_NINE })
F_14:defineMultipositionSwitch("RIO_WEAPON_INTER_100", devices.WEAPONS, 3147, 9961, 10, 1 / 9, "Armament Panel", "RIO Weapon Interval x100ms", { positions = ZERO_TO_NINE })
F_14:defineMultipositionSwitch("RIO_WEAPON_QUANT_10", devices.WEAPONS, 3149, 9962, 10, 1 / 9, "Armament Panel", "RIO Weapon Quantity 10s", { positions = ZERO_TO_NINE })
F_14:defineMultipositionSwitch("RIO_WEAPON_QUANTR_1", devices.WEAPONS, 3150, 9963, 10, 1 / 9, "Armament Panel", "RIO Weapon Quantity 1s", { positions = ZERO_TO_NINE })
F_14:defineMultipositionSwitch("RIO_WEAPON_ATTK_MODE", devices.WEAPONS, 3151, 2022, 5, 0.25, "Armament Panel", "RIO Weapon Attack Mode", { positions = { "CMPTR TGT", "CMPTR IP", "CMPTR PLT", "MAN", "D/L BOMB" } })
F_14:defineMultipositionSwitch("RIO_WEAPON_ELEC_FUSE", devices.WEAPONS, 3152, 58, 5, 0.25, "Armament Panel", "RIO Weapon Elec Fuse", { positions = { "SAFE", "VT", "INST", "DLY 1", "DLY 2" } })
F_14:defineMultipositionSwitch("RIO_WEAPON_MSL_SPD", devices.WEAPONS, 3153, 72, 6, 0.2, "Armament Panel", "RIO Weapon Missile Speed Gate", { positions = { "WIDE", "NAR", "NOSE", "NOSE QTR", "TAIL QTR", "TAIL" } })
F_14:define3PosTumb("RIO_WEAPON_SEL_JETT", devices.WEAPONS, 3154, 78, "Armament Panel", "RIO Weapon Selective Jettison", { positions = { "AUX", "SAFE", "JETT" } })
F_14:defineToggleSwitch("RIO_WEAPON_SEL_JETT_COVER", devices.WEAPONS, 3668, 1069, "Armament Panel", "RIO Weapon Selective Jettison Aux Guard", { positions = CommonPositions.COVER })
F_14:define3PosTumb("RIO_WEAPON_MECH_FUSE", devices.WEAPONS, 3155, 63, "Armament Panel", "RIO RIO Weapon Mech Fuse", { positions = { "NOSE/TAIL", "SAFE", "NOSE" } })
F_14:define3PosTumb("RIO_WEAPON_MSL_OPT", devices.WEAPONS, 3156, 75, "Armament Panel", "RIO RIO Weapon Missile Option", { positions = { "PH ACT", "NORM", "SP PD" } })
F_14:defineToggleSwitch("RIO_WEAPON_BOMB_SINGLE", devices.WEAPONS, 3157, 60, "Armament Panel", "RIO Weapon Bomb Single/Pairs", { positions = { "PRS", "SGL" } })
F_14:defineToggleSwitch("RIO_WEAPON_BOMB_STEP", devices.WEAPONS, 3158, 61, "Armament Panel", "RIO Weapon Bomb Step/Ripple", { positions = { "RPL", "STP" } })
F_14:defineToggleSwitch("RIO_WEAPON_AG_GUN", devices.WEAPONS, 3159, 62, "Armament Panel", "RIO Weapon A/G Gun Mode", { positions = { "OFF", "MIXED" } })
F_14:defineToggleSwitch("RIO_WEAPON_JETT_RACK", devices.WEAPONS, 3160, 66, "Armament Panel", "RIO Weapon Jettison Racks/Weapons", { positions = { "WPNS", "MER TER" } })
F_14:defineToggleSwitch("RIO_WEAPON_JETT_TANK_L", devices.WEAPONS, 3164, 73, "Armament Panel", "RIO Weapon Jettison Left Tank", { positions = JETTISON_TOGGLE_POSITIONS })
F_14:defineToggleSwitch("RIO_WEAPON_JETT_TANK_R", devices.WEAPONS, 3169, 67, "Armament Panel", "RIO Weapon Jettison Right Tank", { positions = JETTISON_TOGGLE_POSITIONS })
F_14:define3PosTumb("RIO_WEAPON_JETT_STAT_1", devices.WEAPONS, 3163, 68, "Armament Panel", "RIO Weapon Jettison Station 1", { positions = { "SW", "SAFE", "SEL" } })
F_14:defineToggleSwitch("RIO_WEAPON_JETT_STAT_3", devices.WEAPONS, 3165, 65, "Armament Panel", "RIO Weapon Jettison Station 3", { positions = JETTISON_TOGGLE_POSITIONS })
F_14:defineToggleSwitch("RIO_WEAPON_JETT_STAT_4", devices.WEAPONS, 3166, 69, "Armament Panel", "RIO Weapon Jettison Station 4", { positions = JETTISON_TOGGLE_POSITIONS })
F_14:defineToggleSwitch("RIO_WEAPON_JETT_STAT_5", devices.WEAPONS, 3167, 70, "Armament Panel", "RIO Weapon Jettison Station 5", { positions = JETTISON_TOGGLE_POSITIONS })
F_14:defineToggleSwitch("RIO_WEAPON_JETT_STAT_6", devices.WEAPONS, 3168, 64, "Armament Panel", "RIO Weapon Jettison Station 6", { positions = JETTISON_TOGGLE_POSITIONS })
F_14:define3PosTumb("RIO_WEAPON_JETT_STAT_8", devices.WEAPONS, 3170, 71, "Armament Panel", "RIO Weapon Jettison Station 8", { positions = { "SW", "SAFE", "SEL" } })
F_14:definePushButton("RIO_WEAPON_AA_LAUNCH", devices.WEAPONS, 3161, 74, "Armament Panel", "RIO Weapon A/A Launch")
F_14:definePushButton("RIO_WEAPON_NEXT_LAUNCH", devices.TID, 3162, 9964, "Armament Panel", "RIO Weapon Next Launch")

-- Computer Address Panel (CAP)
F_14:defineMultipositionSwitch("RIO_CAP_CATRGORY", devices.CAP, 3530, 98, 6, 0.2, "CAP", "RIO CAP Category", { positions = { "BIT", "SPL", "NAV", "TAC DATA", "D/L", "TGT DATA" } })
F_14:definePushButton("RIO_CAP_BTN_4", devices.CAP, 3521, 124, "CAP", "RIO CAP Button 4")
F_14:definePushButton("RIO_CAP_BTN_5", devices.CAP, 3522, 123, "CAP", "RIO CAP Button 5")
F_14:definePushButton("RIO_CAP_BTN_3", devices.CAP, 3520, 125, "CAP", "RIO CAP Button 3")
F_14:definePushButton("RIO_CAP_BTN_2", devices.CAP, 3519, 126, "CAP", "RIO CAP Button 2")
F_14:definePushButton("RIO_CAP_BTN_1", devices.CAP, 3518, 127, "CAP", "RIO CAP Button 1")
F_14:definePushButton("RIO_CAP_BTN_TNG", devices.CAP, 3528, 128, "CAP", "RIO CAP Button TNG NBR")
F_14:definePushButton("RIO_CAP_BTN_10", devices.CAP, 3527, 129, "CAP", "RIO CAP Button 10")
F_14:definePushButton("RIO_CAP_BTN_9", devices.CAP, 3526, 130, "CAP", "RIO CAP Button 9")
F_14:definePushButton("RIO_CAP_BTN_8", devices.CAP, 3525, 131, "CAP", "RIO CAP Button 8")
F_14:definePushButton("RIO_CAP_BTN_7", devices.CAP, 3524, 132, "CAP", "RIO CAP Button 7")
F_14:definePushButton("RIO_CAP_BTN_6", devices.CAP, 3523, 133, "CAP", "RIO CAP Button 6")
F_14:definePushButton("RIO_CAP_BTN_PGM_RESTRT", devices.CAP, 3529, 134, "CAP", "RIO CAP Button PGM RSTRT")
F_14:definePushButton("RIO_CAP_LONG_6", devices.CAP, 3541, 136, "CAP", "RIO CAP LONG 6")
F_14:definePushButton("RIO_CAP_LAT_1", devices.CAP, 3536, 137, "CAP", "RIO CAP LAT 1")
F_14:definePushButton("RIO_CAP_NBR_2", devices.CAP, 3537, 138, "CAP", "RIO CAP NBR 2")
F_14:definePushButton("RIO_CAP_7", devices.CAP, 3542, 139, "CAP", "RIO CAP 7")
F_14:definePushButton("RIO_CAP_HDG_8", devices.CAP, 3543, 140, "CAP", "RIO CAP HDG 8")
F_14:definePushButton("RIO_CAP_SPD_3", devices.CAP, 3538, 141, "CAP", "RIO CAP SPD 3")
F_14:definePushButton("RIO_CAP_ALT_4", devices.CAP, 3539, 143, "CAP", "RIO CAP ALT 4")
F_14:definePushButton("RIO_CAP_9", devices.CAP, 3544, 142, "CAP", "RIO CAP 9")
F_14:definePushButton("RIO_CAP_BRG_0", devices.CAP, 3535, 144, "CAP", "RIO CAP BRG 0")
F_14:definePushButton("RIO_CAP_RNG_5", devices.CAP, 3540, 145, "CAP", "RIO CAP RNG 5")
F_14:definePushButton("RIO_CAP_NE", devices.CAP, 3533, 146, "CAP", "RIO CAP N+E")
F_14:definePushButton("RIO_CAP_SW", devices.CAP, 3532, 147, "CAP", "RIO CAP S-W")
F_14:definePushButton("RIO_CAP_CLEAR", devices.CAP, 3531, 148, "CAP", "RIO CAP Clear")
F_14:definePushButton("RIO_CAP_ENTER", devices.CAP, 3534, 149, "CAP", "RIO CAP Enter")

-- Datalink
F_14:define3PosTumb("RIO_DATALINK_PW", devices.DATALINK, 3602, 413, "Datalink", "RIO Datalink Power", { positions = { "OFF", "AUX", "ON" } })
F_14:defineToggleSwitch("RIO_DATALINK_ANT", devices.DATALINK, 3603, 175, "Datalink", "RIO Datalink Antenna", { positions = { "UHF 1 UPR/DL LWR", "UHF 1 LWR/DL UPR" } })
F_14:defineToggleSwitch("RIO_DATALINK_REPLY", devices.DATALINK, 3604, 176, "Datalink", "RIO Datalink Reply", { positions = { "CANC", "NORM" } })
F_14:defineToggleSwitch("RIO_DATALINK_CAINS", devices.DATALINK, 3605, 177, "Datalink", "RIO Datalink Mode", { positions = { "TAC", "CAINS/WAYPT" } })
F_14:define3PosTumb("RIO_DATALINK_ANTIJAM", devices.DATALINK, 3598, 191, "Datalink", "RIO Datalink Antijam", { positions = { "A-J", "NORM", "TEST" } })
F_14:defineMultipositionSwitch("RIO_DATALINK_FREQ_10", devices.DATALINK, 3599, 196, 10, 1 / 9, "Datalink", "RIO Datalink Freq 10MHz", { positions = ZERO_TO_NINE })
F_14:defineMultipositionSwitch("RIO_DATALINK_FREQ_1", devices.DATALINK, 3600, 195, 10, 1 / 9, "Datalink", "RIO Datalink Freq 1MHz", { positions = ZERO_TO_NINE })
F_14:defineMultipositionSwitch("RIO_DATALINK_FREQ_100", devices.DATALINK, 3601, 197, 10, 1 / 9, "Datalink", "RIO Datalink Freq 100kHz", { positions = ZERO_TO_NINE })
F_14:defineMultipositionSwitch("RIO_DATALINK_ADDR_HI", devices.DATALINK, 3606, 222, 10, 1 / 9, "Datalink", "RIO Datalink Address High", { positions = ZERO_TO_NINE })
F_14:defineMultipositionSwitch("RIO_DATALINK_ADDR_LO", devices.DATALINK, 3607, 223, 10, 1 / 9, "Datalink", "RIO Datalink Address Low", { positions = ZERO_TO_NINE })
F_14:defineMultipositionSwitch("RIO_BEACON_MODE", devices.DATALINK, 3693, 118, 7, 0.1666667, "Datalink", "RIO Beacon Mode")
F_14:definePushButton("RIO_BEACON_ACLS", devices.DATALINK, 3692, 117, "Datalink", "RIO Beacon ACLS Test")
F_14:define3PosTumb("RIO_BEACON_PW", devices.DATALINK, 3691, 96, "Datalink", "RIO Beacon Power", { positions = { "OFF", "STBY", "ON" } })

-- IFF Panel
F_14:define3PosTumb("RIO_IFF_AUDIOLIGHT", devices.IFF, 3626, 161, "IFF", "RIO IFF Audio/Light", { positions = { "LIGHT", "OUT", "AUDIO" } })
F_14:define3PosTumb("RIO_IFF_M1", devices.IFF, 3627, 162, "IFF", "RIO IFF M1", { positions = { "OUT", "ON", "TEST" } })
F_14:define3PosTumb("RIO_IFF_M2", devices.IFF, 3628, 163, "IFF", "RIO IFF M2", { positions = { "OUT", "ON", "TEST" } })
F_14:define3PosTumb("RIO_IFF_M3A", devices.IFF, 3629, 164, "IFF", "RIO IFF M3/A", { positions = { "OUT", "ON", "TEST" } })
F_14:define3PosTumb("RIO_IFF_MC", devices.IFF, 3630, 165, "IFF", "RIO IFF MC", { positions = { "OUT", "ON", "TEST" } })
F_14:define3PosTumb("RIO_IFF_RAD", devices.IFF, 3631, 166, "IFF", "RIO IFF RAD", { positions = { "MON", "OUT", "TEST" } })
F_14:define3PosTumb("RIO_IFF_IDENT", devices.IFF, 3632, 167, "IFF", "RIO IFF Ident", { positions = { "MIC", "OUT", "IDENT" } })
F_14:defineToggleSwitch("RIO_IFF_M4", devices.IFF, 3633, 181, "IFF", "RIO IFF M4", { positions = { "OUT", "ON" } })
F_14:defineMultipositionSwitch("RIO_IFF_CODE", devices.IFF, 3634, 183, 4, 1 / 3, "IFF", "RIO IFF Code", { positions = { "HOLD", "A", "B", "ZERO" } })
F_14:defineMultipositionSwitch("RIO_IFF_MASTER", devices.IFF, 3635, 184, 5, 0.25, "IFF", "RIO IFF Master", { positions = { "OFF", "STBY", "LOW", "NORM", "EMER" } })
F_14:definePushButton("RIO_IFF_TEST", devices.IFF, 3636, 185, "IFF", "RIO IFF Test")
F_14:definePushButton("RIO_IFF_REPLY", devices.IFF, 3637, 186, "IFF", "RIO IFF Reply")
F_14:defineMultipositionSwitch("RIO_IFF_M3_1", devices.IFF, 3638, 2262, 10, 1 / 9, "IFF", "RIO IFF M3 Code 1s", { positions = ZERO_TO_NINE })
F_14:defineMultipositionSwitch("RIO_IFF_M3_10", devices.IFF, 3639, 2261, 10, 1 / 9, "IFF", "RIO IFF M3 Code 10s", { positions = ZERO_TO_NINE })
F_14:defineMultipositionSwitch("RIO_IFF_M3_100", devices.IFF, 3640, 198, 10, 1 / 9, "IFF", "RIO IFF M3 Code 100s", { positions = ZERO_TO_NINE })
F_14:defineMultipositionSwitch("RIO_IFF_M3_1000", devices.IFF, 3641, 199, 10, 1 / 9, "IFF", "RIO IFF M3 Code 1000s", { positions = ZERO_TO_NINE })
F_14:defineMultipositionSwitch("RIO_IFF_M1_1", devices.IFF, 3642, 200, 10, 1 / 9, "IFF", "RIO IFF M1 Code 1s", { positions = ZERO_TO_NINE })
F_14:defineMultipositionSwitch("RIO_IFF_M1_10", devices.IFF, 3643, 201, 10, 1 / 9, "IFF", "RIO IFF M1 Code 10s", { positions = ZERO_TO_NINE })

-- LIQUID Cooling
F_14:define3PosTumb("RIO_LIQUD_COOL", devices.RADAR, 3694, 95, "Radar Panel", "RIO Liquid Cooling Switch", { positions = { "AWG-9", "OFF", "AWG-9/AIM-54" } })

-- LANTIRN (Panel Arg:666)
F_14:defineMultipositionSwitch("RIO_LANTIRN_PW", devices.LANTIRN, 3689, 667, 3, 0.5, "LANTIRN", "RIO LANTIRN Power", { positions = { "OFF", "IMU", "POD" } })
F_14:defineToggleSwitch("RIO_LANTIRN_LASER_ARM", devices.LANTIRN, 3516, 668, "LANTIRN", "RIO LANTIRN Laser Arm Switch", { positions = { "SAFE", "ARM" } })
F_14:definePushButton("RIO_LANTIRN_UNSTOW", devices.LANTIRN, 3704, 669, "LANTIRN", "RIO LANTIRN Operate Mode (Unstow)")
F_14:definePushButton("RIO_LANTIRN_TCS_SEL", devices.LANTIRN, 3498, 670, "LANTIRN", "RIO Video Output Toggle (TCS/LANTIRN)")
F_14:definePushButton("RIO_LANTIRN_IBIT", devices.LANTIRN, 3690, 671, "LANTIRN", "RIO LANTIRN IBIT")
F_14:defineIndicatorLightLANTTop("RIO_LANTIRN_1_OPER", 673, "LANTIRN", "RIO LANTIRN OPER Light (TOP)")
F_14:defineIndicatorLightLANT("RIO_LANTIRN_2_OPERSTBY", 673, "LANTIRN", "RIO LANTIRN OPER STBY Light (BOTH)")
F_14:defineIndicatorLightLANTBottom("RIO_LANTIRN_3_STBY", 673, "LANTIRN", "RIO LANTIRN STBY Light (BOTTOM)")
F_14:defineIndicatorLightLANTTop("RIO_LANTIRN_1_IMU", 674, "LANTIRN", "RIO LANTIRN IMU Light (TOP)")
F_14:defineIndicatorLightLANT("RIO_LANTIRN_2_IMUGPS", 674, "LANTIRN", "RIO LANTIRN IMU GPS Light (BOTH)")
F_14:defineIndicatorLightLANTBottom("RIO_LANTIRN_3_GPS", 674, "LANTIRN", "RIO LANTIRN GPS Light (BOTTOM)")
F_14:defineIndicatorLightLANTTop("RIO_LANTIRN_1_LGP", 675, "LANTIRN", "RIO LANTIRN LGP Light (TOP)")
F_14:defineIndicatorLightLANT("RIO_LANTIRN_2_LGPFLIR", 675, "LANTIRN", "RIO LANTIRN LGP FLIR Light (BOTH)")
F_14:defineIndicatorLightLANTBottom("RIO_LANTIRN_3_FLIR", 675, "LANTIRN", "RIO LANTIRN FLIR Light (BOTTOM)")
F_14:defineIndicatorLightLANTTop("RIO_LANTIRN_1_MUX", 676, "LANTIRN", "RIO LANTIRN MUX Light (TOP)")
F_14:defineIndicatorLightLANT("RIO_LANTIRN_2_MUXEGU", 676, "LANTIRN", "RIO LANTIRN MUX EGU Light (BOTH)")
F_14:defineIndicatorLightLANTBottom("RIO_LANTIRN_3_EGU", 676, "LANTIRN", "RIO LANTIRN EGU Light (BOTTOM)")
F_14:defineIndicatorLightLANTTop("RIO_LANTIRN_1_LASER", 677, "LANTIRN", "RIO LANTIRN LASER Light (TOP)")
F_14:defineIndicatorLightLANT("RIO_LANTIRN_2_LASERSERVO", 677, "LANTIRN", "RIO LANTIRN LASER SERVO Light (BOTH)")
F_14:defineIndicatorLightLANTBottom("RIO_LANTIRN_3_SERVO", 677, "LANTIRN", "RIO LANTIRN SERVO Light (BOTTOM)")
F_14:defineIndicatorLightLANTTop("RIO_LANTIRN_1_FLIR", 678, "LANTIRN", "RIO LANTIRN FLIR Light (TOP)")
F_14:defineIndicatorLightLANT("RIO_LANTIRN_2_FLIRTCS", 678, "LANTIRN", "RIO LANTIRN FLIR TCS Light (BOTH)")
F_14:defineIndicatorLightLANTBottom("RIO_LANTIRN_3_TCS", 678, "LANTIRN", "RIO LANTIRN TCS Light (BOTTOM)")
F_14:defineGatedIndicatorLight("RIO_LANTIRN_IBIT_L", 679, 0.25, 0.55, "LANTIRN", "RIO LANTIRN IBIT Light", { color = Color.GREEN })
F_14:defineGatedIndicatorLight("RIO_LANTIRN_LASERARMED", 680, 0.25, 0.55, "LANTIRN", "RIO LANTIRN LASER ARMED Light", { color = Color.GREEN })

-- Indicator Lights PLT
F_14:defineIndicatorLight("PLT_TACAN_COMAND_PLT", 290, "PLT Indicator Lights", "PILOT TACAN Command Light PLT", { color = Color.GREEN })
F_14:defineIndicatorLight("PLT_TACAN_COMAND_NFO", 291, "PLT Indicator Lights", "PILOT TACAN Command Light NFO", { color = Color.GREEN })
F_14:defineIndicatorLight("PLT_JETT_LIGHT", 701, "PLT Indicator Lights", "PILOT Emergency Stores Jettison Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_FLOOD_LIGHTS", 1800, "PLT Indicator Lights", "PILOT Flood Lights Red", { color = Color.RED })
F_14:defineIndicatorLight("PLT_PANEL_LIGHTS", 1801, "PLT Indicator Lights", "PILOT Panel Lights (inverted)", { color = Color.RED })
F_14:defineIndicatorLight("PLT_INSTRUMENT_LIGHTS", 1802, "PLT Indicator Lights", "PILOT Instrument Lights (inverted)", { color = Color.RED })
F_14:defineIndicatorLight("PLT_FLOOD_LIGHTS_W", 1803, "PLT Indicator Lights", "PILOT Flood Lights White", { color = Color.WHITE })
F_14:defineIndicatorLight("PLT_AOA_SLOW", 3760, "PLT Indicator Lights", "PILOT AOA Slow", { color = Color.GREEN })
F_14:defineIndicatorLight("PLT_AOA_OPT", 3761, "PLT Indicator Lights", "PILOT AOA Optimum", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_AOA_FAST", 3762, "PLT Indicator Lights", "PILOT AOA Fast", { color = Color.RED })
F_14:defineIndicatorLight("PLT_TACAN_GO", 8050, "PLT Indicator Lights", "PILOT TACAN GO Light", { color = Color.GREEN })
F_14:defineIndicatorLight("PLT_TACAN_NOGO", 8051, "PLT Indicator Lights", "PILOT TACAN NOGO Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_MASTER_CAUTION", 9200, "PLT Indicator Lights", "PILOT Weapon Panel Master Caution Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_HOT_TRIGGER", 9201, "PLT Indicator Lights", "PILOT Weapon Panel Hot Trigger Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_COLLISION_LIGHT", 9202, "PLT Indicator Lights", "PILOT Weapon Panel Collision Light", { color = Color.GREEN })
F_14:defineIndicatorLight("PLT_SEAM_LOCK", 9203, "PLT Indicator Lights", "PILOT Weapon Panel SEAM Lock Light", { color = Color.GREEN })
F_14:defineIndicatorLight("PLT_GUN_RATE_HIGH", 9204, "PLT Indicator Lights", "PILOT Weapon Panel Gunrate High Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_GUN_RATE_LOW", 9205, "PLT Indicator Lights", "PILOT Weapon Panel Gunrate Low Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_SW_COOL_ON", 9206, "PLT Indicator Lights", "PILOT Weapon Panel Sidewinder Cooling ON Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_SW_COOL_OFF", 9207, "PLT Indicator Lights", "PILOT Weapon Panel Sidewinder Cooling OFF Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_MSL_PREP_ON", 9208, "PLT Indicator Lights", "PILOT Weapon Panel Missle Prepare ON Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_MSL_PREP_OFF", 9209, "PLT Indicator Lights", "PILOT Weapon Panel Missle Prepare OFF Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_MSL_MODE_NORM", 9210, "PLT Indicator Lights", "PILOT Weapon Panel Missle Mode Normal Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_MSL_MODE_BORE", 9211, "PLT Indicator Lights", "PILOT Weapon Panel Missle Mode Boresight Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_HUD_LIGHT_WHEELS", 9350, "PLT Indicator Lights", "PILOT HUD Light Wheels", { color = Color.RED })
F_14:defineIndicatorLight("PLT_HUD_LIGHT_BRAKES", 9351, "PLT Indicator Lights", "PILOT HUD Light Brakes", { color = Color.RED })
F_14:defineIndicatorLight("PLT_HUD_LIGHT_ACLSAP", 9352, "PLT Indicator Lights", "PILOT HUD Light ACLS/AP", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_HUD_LIGHT_NWS", 9353, "PLT Indicator Lights", "PILOT HUD Light NWS Enga", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_HUD_LIGHT_AUTOTHR", 9354, "PLT Indicator Lights", "PILOT HUD Light Auto Throttle", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_HUD_LIGHT_RSTALL", 9355, "PLT Indicator Lights", "PILOT HUD Right Stall", { color = Color.RED })
F_14:defineIndicatorLight("PLT_HUD_LIGHT_LSTALL", 9356, "PLT Indicator Lights", "PILOT HUD Left Stall", { color = Color.RED })
F_14:defineIndicatorLight("PLT_HUD_LIGHT_SAM", 9357, "PLT Indicator Lights", "PILOT HUD SAM", { color = Color.RED })
F_14:defineIndicatorLight("PLT_HUD_LIGHT_AAA", 9358, "PLT Indicator Lights", "PILOT HUD AAA", { color = Color.RED })
F_14:defineIndicatorLight("PLT_HUD_LIGHT_AI", 9359, "PLT Indicator Lights", "PILOT HUD AI", { color = Color.RED })
F_14:defineIndicatorLight("PLT_VDI_LIGHT_ADJAC", 9360, "PLT Indicator Lights", "PILOT VDI ADJ A/C Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_VDI_LIGHT_LANDCHK", 9361, "PLT Indicator Lights", "PILOT VDI LANDING CHK Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_VDI_LIGHT_ACLRDY", 9362, "PLT Indicator Lights", "PILOT VDI ACL READY Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_VDI_LIGHT_APCLR", 9363, "PLT Indicator Lights", "PILOT VDI A/P CPLR Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_VDI_LIGHT_CMDCON", 9364, "PLT Indicator Lights", "PILOT VDI CMD CONTROL Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_VDI_LIGHT_10SEC", 9365, "PLT Indicator Lights", "PILOT VDI 10 SECONDS Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_VDI_LIGHT_TILT", 9366, "PLT Indicator Lights", "PILOT VDI TILT Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_VDI_LIGHT_VOICE", 9367, "PLT Indicator Lights", "PILOT VDI VOICE Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_VDI_LIGHT_AUTOTH", 9368, "PLT Indicator Lights", "PILOT VDI AUTO THRO Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_VDI_LIGHT_APREF", 9369, "PLT Indicator Lights", "PILOT VDI A/P REF Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_GEAR_LIGHT", 15001, "PLT Indicator Lights", "PILOT Landing Gear Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_REFUELPROBE_LIGHT", 15002, "PLT Indicator Lights", "PILOT Refuel Probe Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_MASTERTEST_GO", 15010, "PLT Indicator Lights", "PILOT MASTER TEST GO Light", { color = Color.GREEN })
F_14:defineIndicatorLight("PLT_MASTERTEST_NOGO", 15011, "PLT Indicator Lights", "PILOT MASTER TEST NOGO Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_R_ENG_FIRE", 15014, "PLT Indicator Lights", "PILOT Right Engine Fire Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_L_ENG_FIRE", 15015, "PLT Indicator Lights", "PILOT Left Engine Fire Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_WARN_LGEN", 15016, "PLT Indicator Lights", "PILOT Warning Lamp Left Generator", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_LOILHOT", 15017, "PLT Indicator Lights", "PILOT Warning Lamp Left Oil Hot", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_LFUELPRESS", 15018, "PLT Indicator Lights", "PILOT Warning Lamp Left Fuel Pressure", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_ENGFIREEXT", 15019, "PLT Indicator Lights", "PILOT Warning Lamp Engine Fire Extinguisher", { color = Color.GREEN })
F_14:defineIndicatorLight("PLT_WARN_RGEN", 15020, "PLT Indicator Lights", "PILOT Warning Lamp Right Generator", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_ROILHOT", 15022, "PLT Indicator Lights", "PILOT Warning Lamp Right Oil Hot", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_RFUELPRESS", 15021, "PLT Indicator Lights", "PILOT Warning Lamp Right Fuel Pressure", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_WINGSWEEP", 15023, "PLT Indicator Lights", "PILOT Warning Lamp Wing Sweep", { color = Color.GREEN })
F_14:defineIndicatorLight("PLT_WARN_AUXFIREEXT", 15024, "PLT Indicator Lights", "PILOT Warning Lamp Auxiliary Fire Extinguisher", { color = Color.GREEN })
F_14:defineIndicatorLight("PLT_WARN_YAWSTABOP", 15025, "PLT Indicator Lights", "PILOT Warning Lamp Yaw Stabilizer Op", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_YAWSTABOUT", 15026, "PLT Indicator Lights", "PILOT Warning Lamp Yaw Stabilizer Out", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_CANOPY", 15027, "PLT Indicator Lights", "PILOT Warning Lamp Canopy", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_CADC", 15028, "PLT Indicator Lights", "PILOT Warning Lamp CADC", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_LFUELLOW", 15029, "PLT Indicator Lights", "PILOT Warning Lamp Left Fuel Low", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_WSHIELDHOT", 15030, "PLT Indicator Lights", "PILOT Warning Lamp Windshield Hot", { color = Color.GREEN })
F_14:defineIndicatorLight("PLT_WARN_EMERGJETT", 15031, "PLT Indicator Lights", "PILOT Warning Lamp Emergency Jettison", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_OXYLOW", 15032, "PLT Indicator Lights", "PILOT Warning Lamp Qxygen Low", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_BINGO", 15033, "PLT Indicator Lights", "PILOT Warning Lamp Bingo Fuel", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_HYDPRESS", 15034, "PLT Indicator Lights", "PILOT Warning Lamp Hydraulic Pressure", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_RFUELLOW", 15035, "PLT Indicator Lights", "PILOT Warning Lamp Right Fuel Low", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_MACHTRIM", 15036, "PLT Indicator Lights", "PILOT Warning Lamp Mach Trim", { color = Color.GREEN })
F_14:defineIndicatorLight("PLT_WARN_PITCHSTAB", 15037, "PLT Indicator Lights", "PILOT Warning Lamp Pitch Stabilizer", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_BLEEDDUCT", 15038, "PLT Indicator Lights", "PILOT Warning Lamp Bleed Duct", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_ROLLSTAB", 15039, "PLT Indicator Lights", "PILOT Warning Lamp Roll Stabilizer", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_PITCHSTAB2", 15040, "PLT Indicator Lights", "PILOT Warning Lamp Pitch Stabilizer 2", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_AUTOPLT", 15041, "PLT Indicator Lights", "PILOT Warning Lamp Autopilot", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_LOVSPVALVE", 15042, "PLT Indicator Lights", "PILOT Warning Lamp Left Ovsp Valve", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_ROVSPVALVE", 15043, "PLT Indicator Lights", "PILOT Warning Lamp Right Ovsp Valve", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_RRAMP", 15044, "PLT Indicator Lights", "PILOT Warning Lamp Right Ramp", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_LAUNCHBAR", 15045, "PLT Indicator Lights", "PILOT Warning Lamp Launchbar", { color = Color.GREEN })
F_14:defineIndicatorLight("PLT_WARN_FLAP", 15046, "PLT Indicator Lights", "PILOT Warning Lamp Flap", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_HZTAILAUTH", 15047, "PLT Indicator Lights", "PILOT Warning Lamp Horizontal Tail Auth", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_OILPRESS", 15048, "PLT Indicator Lights", "PILOT Warning Lamp Oil Pressure", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_LRAMP", 15049, "PLT Indicator Lights", "PILOT Warning Lamp Left Ramp", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_LADDER", 15050, "PLT Indicator Lights", "PILOT Warning Lamp Ladder", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_RINLET", 15051, "PLT Indicator Lights", "PILOT Warning Lamp Right Inlet", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_INLETICE", 15052, "PLT Indicator Lights", "PILOT Warning Lamp Inlet Ice", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_RUDDERAUTH", 15053, "PLT Indicator Lights", "PILOT Warning Lamp Rudder Auth", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_LINLET", 15054, "PLT Indicator Lights", "PILOT Warning Lamp Left Inlet", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_ANRS", 15055, "PLT Indicator Lights", "PILOT Warning Lamp ANRS", { color = Color.GREEN })
F_14:defineIndicatorLight("PLT_WARN_ROLLSTAB2", 15056, "PLT Indicator Lights", "PILOT Warning Lamp Roll Stabilizer 2", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_SPOILERS", 15057, "PLT Indicator Lights", "PILOT Warning Lamp Spoilers", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_TRANSRECT", 15058, "PLT Indicator Lights", "PILOT Warning Lamp Trans Rect", { color = Color.GREEN })
F_14:defineIndicatorLight("PLT_WARN_REDUCESPEED", 15059, "PLT Indicator Lights", "PILOT Warning Lamp Reduce Speed", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_INTERTRIM", 15060, "PLT Indicator Lights", "PILOT Warning Lamp Inter Trim", { color = Color.GREEN })
F_14:defineIndicatorLight("PLT_WARN_LENGSEC", 15061, "PLT Indicator Lights", "PILOT Warning Lamp Left Engine Secondary", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_RATS", 15062, "PLT Indicator Lights", "PILOT Warning Lamp RATS", { color = Color.GREEN })
F_14:defineIndicatorLight("PLT_WARN_STARTVALVE", 15063, "PLT Indicator Lights", "PILOT Warning Lamp Start Valve", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_WARN_RENGSEC", 15064, "PLT Indicator Lights", "PILOT Warning Lamp Right Engine Secondary", { color = Color.YELLOW })
F_14:defineIndicatorLight("PLT_VDI_LIGHT_WAVEOFF", 15070, "PLT Indicator Lights", "PILOT VDI WAVE OFF Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_VDI_LIGHT_WINGSWEEP", 15071, "PLT Indicator Lights", "PILOT VDI WING SWEEP Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_VDI_LIGHT_REDUCESPD", 15072, "PLT Indicator Lights", "PILOT VDI REDUCE SPD Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_VDI_LIGHT_ALTLOW", 15073, "PLT Indicator Lights", "PILOT VDI ALT LOW Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_HOOK_LIGHT", 15090, "PLT Indicator Lights", "PILOT Hook Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_RADAR_ALT_LIGHT", 19107, "PLT Indicator Lights", "PILOT Radar Altimeter Warning Light", { color = Color.RED })
F_14:defineIndicatorLight("PLT_RADAR_ALT_TEST_LIGHT", 681, "PLT Indicator Lights", "PILOT Radar Altimeter Test Light", { color = Color.GREEN })
F_14:defineIndicatorLight("PLT_SLATS_IND_LIGHT", 8310, "Gauges as Light", "PILOT Slats Indicator as Light")
F_14:defineIndicatorLight("PLT_FLAPS_IND_LIGHT", 8311, "Gauges as Light", "PILOT Flaps Indicator as Light")
F_14:defineIndicatorLight("PLT_SPDBRK_IND_LIGHT", 8307, "Gauges as Light", "PILOT Speedbrake Indicator as Light")
F_14:defineIndicatorLight("PLT_SPDBRK_FULL_LIGHT", 8308, "Gauges as Light", "PILOT Speedbrake Full Indicator as Light")
F_14:defineIndicatorLightZone1("PLT_WEAPON_STORE_1A_STORE_L", 9221, "Gauges as Light", "PILOT Weapon Store 1A as Light (STORE)")
F_14:defineIndicatorLightZone1("PLT_WEAPON_STORE_1B_STORE_L", 9222, "Gauges as Light", "PILOT Weapon Store 1B as Light (STORE)")
F_14:defineIndicatorLightZone1("PLT_WEAPON_STORE_3_STORE_L", 9223, "Gauges as Light", "PILOT Weapon Store 3 as Light (STORE)")
F_14:defineIndicatorLightZone1("PLT_WEAPON_STORE_4_STORE_L", 9224, "Gauges as Light", "PILOT Weapon Store 4 as Light (STORE)")
F_14:defineIndicatorLightZone1("PLT_WEAPON_STORE_5_STORE_L", 9225, "Gauges as Light", "PILOT Weapon Store 5 as Light (STORE)")
F_14:defineIndicatorLightZone1("PLT_WEAPON_STORE_6_STORE_L", 9226, "Gauges as Light", "PILOT Weapon Store 6 as Light (STORE)")
F_14:defineIndicatorLightZone1("PLT_WEAPON_STORE_8B_STORE_L", 9227, "Gauges as Light", "PILOT Weapon Store 8B as Light (STORE)")
F_14:defineIndicatorLightZone1("PLT_WEAPON_STORE_8A_STORE_L", 9228, "Gauges as Light", "PILOT Weapon Store 8A as Light (STORE)")
F_14:defineIndicatorLightZone2("PLT_WEAPON_STORE_1A_READY_L", 9221, "Gauges as Light", "PILOT Weapon Store 1A as Light (READY)")
F_14:defineIndicatorLightZone2("PLT_WEAPON_STORE_1B_READY_L", 9222, "Gauges as Light", "PILOT Weapon Store 1B as Light (READY)")
F_14:defineIndicatorLightZone2("PLT_WEAPON_STORE_3_READY_L", 9223, "Gauges as Light", "PILOT Weapon Store 3 as Light (READY)")
F_14:defineIndicatorLightZone2("PLT_WEAPON_STORE_4_READY_L", 9224, "Gauges as Light", "PILOT Weapon Store 4 as Light (READY)")
F_14:defineIndicatorLightZone2("PLT_WEAPON_STORE_5_READY_L", 9225, "Gauges as Light", "PILOT Weapon Store 5 as Light (READY)")
F_14:defineIndicatorLightZone2("PLT_WEAPON_STORE_6_READY_L", 9226, "Gauges as Light", "PILOT Weapon Store 6 as Light (READY)")
F_14:defineIndicatorLightZone2("PLT_WEAPON_STORE_8B_READY_L", 9227, "Gauges as Light", "PILOT Weapon Store 8B as Light (READY)")
F_14:defineIndicatorLightZone2("PLT_WEAPON_STORE_8A_READY_L", 9228, "Gauges as Light", "PILOT Weapon Store 8A as Light (READY)")
F_14:defineIndicatorLight("PLT_GEAR_NOSE_OFF_L", 8300, "Gauges as Light", "PILOT Nose Gear OFF Flag as Light")
F_14:defineIndicatorLight("PLT_GEAR_NOSE_IND_L", 8301, "Gauges as Light", "PILOT Nose Gear Indicator as Light")
F_14:defineIndicatorLight("PLT_GEAR_L_OFF_L", 8303, "Gauges as Light", "PILOT Left Gear OFF Flag as Light")
F_14:defineIndicatorLight("PLT_GEAR_L_IND_L", 8302, "Gauges as Light", "PILOT Left Gear Indicator as Light")
F_14:defineIndicatorLight("PLT_GEAR_R_OFF_L", 8304, "Gauges as Light", "PILOT Right Gear OFF Flag as Light")
F_14:defineIndicatorLight("PLT_GEAR_R_IND_L", 8305, "Gauges as Light", "PILOT Right Gear Indicator as Light")

-- Indicator Lights RIO
F_14:defineIndicatorLight("RIO_SCP_RECORD_STBY_L", 92, "RIO Indicator Lights", "RIO SCP Record Standby Light", { color = Color.RED })
F_14:defineIndicatorLight("RIO_SCP_RECORD_REC_L", 93, "RIO Indicator Lights", "RIO SCP Record Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_SCP_RECORD_END_L", 94, "RIO Indicator Lights", "RIO SCP Record End of Tape Light", { color = Color.RED })
F_14:defineIndicatorLight("RIO_HCU_PW_RESET_L", 407, "RIO Indicator Lights", "RIO HCU Power Reset Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_HCS_WCS_PW_L", 408, "RIO Indicator Lights", "RIO HCU WCS Power Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_HCU_IR_STBY_L", 407, "RIO Indicator Lights", "RIO HCU IR Standby Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_FLOOD_LIGHTS", 1804, "RIO Indicator Lights", "RIO Flood Lights", { color = Color.RED })
F_14:defineIndicatorLight("RIO_PANEL_LIGHTS", 1805, "RIO Indicator Lights", "RIO Panel Lights (inverted)", { color = Color.RED })
F_14:defineIndicatorLight("RIO_INSTRUMENT_LIGHTS", 1806, "RIO Indicator Lights", "RIO Instrument Lights (inverted)", { color = Color.RED })
F_14:defineIndicatorLight("RIO_FLOOD_LIGHTS_W", 1807, "RIO Indicator Lights", "RIO White Flood Lights", { color = Color.WHITE })
F_14:defineIndicatorLight("RIO_ACLS_TEST_LIGHT", 2016, "RIO Indicator Lights", "RIO ACLS Test Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_CAD_OXYLOW", 2199, "RIO Indicator Lights", "RIO CAD OXY LOW Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_MASTERCAUTION_LIGHT", 2200, "RIO Indicator Lights", "RIO MASTER CAUTION Light", { color = Color.RED })
F_14:defineIndicatorLight("RIO_IFF_LIGHT", 2201, "RIO Indicator Lights", "RIO IFF Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_RCV_LIGHT", 2202, "RIO Indicator Lights", "RIO RCV Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_XMIT_LIGHT", 2203, "RIO Indicator Lights", "RIO XMIT Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_SAM_LIGHT", 2204, "RIO Indicator Lights", "RIO SAM Light", { color = Color.RED })
F_14:defineIndicatorLight("RIO_AAA_LIGHT", 2205, "RIO Indicator Lights", "RIO AAA Light", { color = Color.RED })
F_14:defineIndicatorLight("RIO_CW_LIGHT", 2206, "RIO Indicator Lights", "RIO CW Light", { color = Color.RED })
F_14:defineIndicatorLight("RIO_AI_LIGHT", 2208, "RIO Indicator Lights", "RIO AI Light", { color = Color.RED })
F_14:defineIndicatorLight("RIO_CAD_CDHOT", 2209, "RIO Indicator Lights", "RIO CAD C D HOT Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_CAD_CABINPRESS", 2210, "RIO Indicator Lights", "RIO CAD CABIN PRESS Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_CAD_FUELLOW", 2211, "RIO Indicator Lights", "RIO CAD FUEL LOW Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_CAD_CANOPY", 2212, "RIO Indicator Lights", "RIO CAD CANOPY Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_CAD_FUZEHV", 2213, "RIO Indicator Lights", "RIO CAD FUZE HV Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_CAD_RDRENABLED", 2214, "RIO Indicator Lights", "RIO CAD RDR ENABLED Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_CAD_COOLINGAIR", 2215, "RIO Indicator Lights", "RIO CAD COOLING AIR Light", { color = Color.YELLOW })
F_14:defineIndicatorLight("RIO_CAD_MSLCOND", 2216, "RIO Indicator Lights", "RIO CAD MSL COND Light", { color = Color.YELLOW })
F_14:defineIndicatorLight("RIO_CAD_AWG9COND", 2217, "RIO Indicator Lights", "RIO CAD C D HOT Light", { color = Color.YELLOW })
F_14:defineIndicatorLight("RIO_CAD_NAVCOMP", 2218, "RIO Indicator Lights", "RIO CAD NAV COMP Light", { color = Color.YELLOW })
F_14:defineIndicatorLight("RIO_CAD_FILMLOW", 2219, "RIO Indicator Lights", "RIO CAD FILM LOW Light", { color = Color.YELLOW })
F_14:defineIndicatorLight("RIO_CAD_IMU", 2220, "RIO Indicator Lights", "RIO CAD IMU Light", { color = Color.YELLOW })
F_14:defineIndicatorLight("RIO_CAD_AHRS", 2221, "RIO Indicator Lights", "RIO CAD AHRS Light", { color = Color.YELLOW })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_WAVEOFF", 2222, "RIO Indicator Lights", "RIO DDI WAVE OFF Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_LANDCHK", 2223, "RIO Indicator Lights", "RIO DDI LAND CHK Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_ACLBEAC", 2224, "RIO Indicator Lights", "RIO DDI ACL BEAC Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_ACLRDY", 2225, "RIO Indicator Lights", "RIO DDI ACL RDY Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_APCPLR", 2226, "RIO Indicator Lights", "RIO DDI A PC PLR Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_10SEC", 2227, "RIO Indicator Lights", "RIO DDI 10 SEC Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_ADJAC", 2228, "RIO Indicator Lights", "RIO DDI ADJ A C Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_VOICE", 2229, "RIO Indicator Lights", "RIO DDI VOICE Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_TILT", 2230, "RIO Indicator Lights", "RIO DDI TILT Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_CMDCHG", 2231, "RIO Indicator Lights", "RIO DDI CMD CHG Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_ALTCHG", 2232, "RIO Indicator Lights", "RIO DDI ALT CHG Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_MONALT", 2233, "RIO Indicator Lights", "RIO DDI MON ALT Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_MANUAL", 2234, "RIO Indicator Lights", "RIO DDI MANUAL Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_SPDCHG", 2235, "RIO Indicator Lights", "RIO DDI SPD CHG Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_MONSPD", 2236, "RIO Indicator Lights", "RIO DDI MON SPD Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_CMDCTRL", 2237, "RIO Indicator Lights", "RIO DDI CMD CTRL Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_CHGCHN", 2238, "RIO Indicator Lights", "RIO DDI CHG CHN Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_HDGCHN", 2239, "RIO Indicator Lights", "RIO DDI HDG CHN Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_CANCRPY", 2240, "RIO Indicator Lights", "RIO DDI CANC RPY Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_FWDVEC", 2241, "RIO Indicator Lights", "RIO DDI FWD VEC Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_AFTVEC", 2242, "RIO Indicator Lights", "RIO DDI AFT VEC Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_COIVEC", 2243, "RIO Indicator Lights", "RIO DDI COI VEC Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_NOMSG", 2244, "RIO Indicator Lights", "RIO DDI NO MSG Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_10WAYPT", 2245, "RIO Indicator Lights", "RIO DDI 10 WAYPT Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_HANDOVER", 2246, "RIO Indicator Lights", "RIO DDI HANDOVER Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_ORBIT", 2247, "RIO Indicator Lights", "RIO DDI ORBIT Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_CHALNGE", 2248, "RIO Indicator Lights", "RIO DDI CHALNGE Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_ARM1", 2249, "RIO Indicator Lights", "RIO DDI ARM 1 Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_ARM2", 2250, "RIO Indicator Lights", "RIO DDI ARM 2 Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_ARM3", 2251, "RIO Indicator Lights", "RIO DDI ARM 3 Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_NOTCMD", 2252, "RIO Indicator Lights", "RIO DDI NOT CMD Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_FRELAN", 2253, "RIO Indicator Lights", "RIO DDI FRE LAN Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_DISGAGE", 2254, "RIO Indicator Lights", "RIO DDI DISGAGE Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_ABORT", 2255, "RIO Indicator Lights", "RIO DDI ABORT Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_BEACON", 2256, "RIO Indicator Lights", "RIO DDI BEAC ON Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_SEACDUB", 2257, "RIO Indicator Lights", "RIO DDI SEAC DUB Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_DROP", 2258, "RIO Indicator Lights", "RIO DDI DROP Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_BEACOFF", 2259, "RIO Indicator Lights", "RIO DDI BEAC OFF Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDI_LIGHTS_RETBASE", 2260, "RIO Indicator Lights", "RIO DDI RET BASE Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_TID_SCREEN_LIGHT", 3450, "RIO Indicator Lights", "RIO TID Screen Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_IFF_TEST_LIGHT", 8052, "RIO Indicator Lights", "RIO IFF Test Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_IFF_REPLY_LIGHT", 8053, "RIO Indicator Lights", "RIO IFF Reply Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_TACAN_GO", 8893, "RIO Indicator Lights", "RIO TACAN GO Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_TACAN_NOGO", 8892, "RIO Indicator Lights", "RIO TACAN NOGO Light", { color = Color.RED })
F_14:defineIndicatorLight("RIO_DDD_LIGHTS_ANTTRK", 11503, "RIO Indicator Lights", "RIO DDD ANT TRK Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDD_LIGHTS_RDROT", 11504, "RIO Indicator Lights", "RIO DDD RDROT Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDD_LIGHTS_JAT", 11505, "RIO Indicator Lights", "RIO DDD JAT Light", { color = Color.GREEN })
F_14:defineIndicatorLight("RIO_DDD_LIGHTS_IROT", 11506, "RIO Indicator Lights", "RIO DDD IROT Light", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_TID_STBY_LIGHT_1", 490, "RIO Indicator Lights", "RIO TDI Standby Light", { color = Color.GREEN })
F_14:defineIndicatorLightZone2("RIO_TID_STBY_LIGHT_2", 490, "RIO Indicator Lights", "RIO TDI Standby Light (blue)", { color = Color.BLUE })
F_14:defineIndicatorLightZone1("RIO_TID_READY_LIGHT_1", 491, "RIO Indicator Lights", "RIO TDI Ready Light", { color = Color.GREEN })
F_14:defineIndicatorLightZone2("RIO_TID_READY_LIGHT_2", 491, "RIO Indicator Lights", "RIO TDI Ready Light (blue)", { color = Color.BLUE })
F_14:defineIndicatorLightZone1("RIO_LAUNCH_LIGHT_1", 492, "RIO Indicator Lights", "RIO Launch Light", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_LAUNCH_LIGHT_2", 492, "RIO Indicator Lights", "RIO Launch Light", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_DECM_LIGHT", 493, "RIO Indicator Lights", "RIO DECM Standby Light", { color = Color.YELLOW })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_CLEAR_1", 5550, "RIO Indicator Lights", "RIO CAP CLEAR Light", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_CAP_LIGHT_CLEAR_2", 5550, "RIO Indicator Lights", "RIO CAP CLEAR Light", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_SW_1", 5551, "RIO Indicator Lights", "RIO CAP SW Light", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_CAP_LIGHT_SW_2", 5551, "RIO Indicator Lights", "RIO CAP SW Light", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_NE_1", 5552, "RIO Indicator Lights", "RIO CAP NE Light", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_CAP_LIGHT_NE_2", 5552, "RIO Indicator Lights", "RIO CAP NE Light", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_ENTER_1", 5553, "RIO Indicator Lights", "RIO CAP ENTER Light", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_CAP_LIGHT_ENTER_2", 5553, "RIO Indicator Lights", "RIO CAP ENTER Light", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_1_1", 5554, "RIO Indicator Lights", "RIO CAP 1 Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_CAP_LIGHT_1_2", 5554, "RIO Indicator Lights", "RIO CAP 1 Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_2_1", 5555, "RIO Indicator Lights", "RIO CAP 2 Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_CAP_LIGHT_2_2", 5555, "RIO Indicator Lights", "RIO CAP 2 Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_3_1", 5556, "RIO Indicator Lights", "RIO CAP 3 Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_CAP_LIGHT_3_2", 5556, "RIO Indicator Lights", "RIO CAP 3 Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_4_1", 5557, "RIO Indicator Lights", "RIO CAP 4 Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_CAP_LIGHT_4_2", 5557, "RIO Indicator Lights", "RIO CAP 4 Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_5_1", 5558, "RIO Indicator Lights", "RIO CAP 5 Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_CAP_LIGHT_5_2", 5558, "RIO Indicator Lights", "RIO CAP 5 Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_6_1", 5559, "RIO Indicator Lights", "RIO CAP 6 Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_CAP_LIGHT_6_2", 5559, "RIO Indicator Lights", "RIO CAP 6 Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_7_1", 5560, "RIO Indicator Lights", "RIO CAP 7 Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_CAP_LIGHT_7_2", 5560, "RIO Indicator Lights", "RIO CAP 7 Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_8_1", 5561, "RIO Indicator Lights", "RIO CAP 8 Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_CAP_LIGHT_8_2", 5561, "RIO Indicator Lights", "RIO CAP 8 Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_9_1", 5562, "RIO Indicator Lights", "RIO CAP 9 Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_CAP_LIGHT_9_2", 5562, "RIO Indicator Lights", "RIO CAP 9 Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_0_1", 5563, "RIO Indicator Lights", "RIO CAP 0 Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_CAP_LIGHT_0_2", 5563, "RIO Indicator Lights", "RIO CAP 0 Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_BTN6", 5564, "RIO Indicator Lights", "RIO CAP BTN 6 Light", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_BTN7", 5565, "RIO Indicator Lights", "RIO CAP BTN 7 Light", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_BTN8", 5566, "RIO Indicator Lights", "RIO CAP BTN 8 Light", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_BTN9", 5567, "RIO Indicator Lights", "RIO CAP BTN 9 Light", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_BTN1", 5568, "RIO Indicator Lights", "RIO CAP BTN 1 Light", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_BTN2", 5569, "RIO Indicator Lights", "RIO CAP BTN 2 Light", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_BTN3", 5570, "RIO Indicator Lights", "RIO CAP BTN 3 Light", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_BTN4", 5571, "RIO Indicator Lights", "RIO CAP BTN 4 Light", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_BTN5", 5572, "RIO Indicator Lights", "RIO CAP BTN 5 Light", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_TNG_NBR_1", 5573, "RIO Indicator Lights", "RIO CAP TNG NBR Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_CAP_LIGHT_TNG_NBR_2", 5573, "RIO Indicator Lights", "RIO CAP TNG NBR Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_PGM_RESTART_1", 5574, "RIO Indicator Lights", "RIO CAP PGM Restart Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_CAP_LIGHT_PGM_RESTART_2", 5574, "RIO Indicator Lights", "RIO CAP PGM Restart Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CAP_LIGHT_BTN10", 5590, "RIO Indicator Lights", "RIO CAP BTN 10 Light", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_DDD_LIGHT_RDR_1", 6111, "RIO Indicator Lights", "RIO DDD RDR Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_DDD_LIGHT_RDR_2", 6111, "RIO Indicator Lights", "RIO DDD RDR Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_DDD_LIGHT_IR_1", 6112, "RIO Indicator Lights", "RIO DDD IR Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_DDD_LIGHT_IR_2", 6112, "RIO Indicator Lights", "RIO DDD IR Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_DDD_LIGHT_IFF_1", 6113, "RIO Indicator Lights", "RIO DDD IFF Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_DDD_LIGHT_IFF_2", 6113, "RIO Indicator Lights", "RIO DDD IFF Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_DDD_LIGHT_PDSTT_1", 6114, "RIO Indicator Lights", "RIO DDD PDSTT Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_DDD_LIGHT_PDSTT_2", 6114, "RIO Indicator Lights", "RIO DDD PDSTT Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_DDD_LIGHT_PSTT_1", 6115, "RIO Indicator Lights", "RIO DDD PULSE STT Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_DDD_LIGHT_PSTT_2", 6115, "RIO Indicator Lights", "RIO DDD PULSE STT Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_DDD_LIGHT_PDSEARCH_1", 6116, "RIO Indicator Lights", "RIO DDD PDSEARCH Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_DDD_LIGHT_PDSEARCH_2", 6116, "RIO Indicator Lights", "RIO DDD PDSEARCH Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_DDD_LIGHT_RWS_1", 6117, "RIO Indicator Lights", "RIO DDD RWS Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_DDD_LIGHT_RWS_2", 6117, "RIO Indicator Lights", "RIO DDD RWS Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_DDD_LIGHT_TWS_AUTO_1", 6118, "RIO Indicator Lights", "RIO DDD TWS AUTO Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_DDD_LIGHT_TWS_AUTO_2", 6118, "RIO Indicator Lights", "RIO DDD TWS AUTO Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_DDD_LIGHT_TWS_MAN_1", 6119, "RIO Indicator Lights", "RIO DDD TWS MAN Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_DDD_LIGHT_TWS_MAN_2", 6119, "RIO Indicator Lights", "RIO DDD TWS MAN Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_DDD_LIGHT_PSEARCH_1", 6120, "RIO Indicator Lights", "RIO DDD PSEARCH Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_DDD_LIGHT_PSEARCH_2", 6120, "RIO Indicator Lights", "RIO DDD PSEARCH Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CCM_LIGHT_SPL_1", 6121, "RIO Indicator Lights", "RIO CCM SPL Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_CCM_LIGHT_SPL_2", 6121, "RIO Indicator Lights", "RIO CCM SPL Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CCM_LIGHT_ALTOFF_1", 6122, "RIO Indicator Lights", "RIO CCM ALT OFF Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_CCM_LIGHT_ALTOFF_2", 6122, "RIO Indicator Lights", "RIO CCM ALT OFF Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_CCM_LIGHT_VGS_1", 6123, "RIO Indicator Lights", "RIO CCM VGS Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_CCM_LIGHT_VGS_2", 6123, "RIO Indicator Lights", "RIO CCM VGS Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_TID_TRACKHOLD_LIGHT", 6125, "RIO Indicator Lights", "RIO TID TRACKHOLD Light", { color = Color.RED })
F_14:defineIndicatorLightZone1("RIO_TID_CLSN_LIGHT_1", 6126, "RIO Indicator Lights", "RIO TID CLSN Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_TID_CLSN_LIGHT_2", 6126, "RIO Indicator Lights", "RIO TID CLSN Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_TID_LIGHT_RIDDSBL_1", 6127, "RIO Indicator Lights", "RIO TID RID DSBL Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_TID_LIGHT_RIDDSBL_2", 6127, "RIO Indicator Lights", "RIO TID RID DSBL Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_TID_LIGHT_ALTNUM_1", 6128, "RIO Indicator Lights", "RIO TID ALT NUM Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_TID_LIGHT_ALTNUM_2", 6128, "RIO Indicator Lights", "RIO TID ALT NUM Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_TID_LIGHT_SYMELEM_1", 6129, "RIO Indicator Lights", "RIO TID SYM ELEM Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_TID_LIGHT_SYMELEM_2", 6129, "RIO Indicator Lights", "RIO TID SYM ELEM Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_TID_LIGHT_DATALINK_1", 6130, "RIO Indicator Lights", "RIO TID DATALINK Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_TID_LIGHT_DATALINK_2", 6130, "RIO Indicator Lights", "RIO TID DATALINK Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_TID_LIGHT_JAM_1", 6131, "RIO Indicator Lights", "RIO TID JAM STROBE Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_TID_LIGHT_JAM_2", 6131, "RIO Indicator Lights", "RIO TID JAM STROBE Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_TID_LIGHT_NONATTK_1", 6132, "RIO Indicator Lights", "RIO TID NON ATTK Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_TID_LIGHT_NONATTK_2", 6132, "RIO Indicator Lights", "RIO TID NON ATTK Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_TID_LIGHT_LZ_1", 6133, "RIO Indicator Lights", "RIO TID LAUNCH ZONE Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_TID_LIGHT_LZ_2", 6133, "RIO Indicator Lights", "RIO TID LAUNCH ZONE Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_TID_LIGHT_VELVEC_1", 6134, "RIO Indicator Lights", "RIO TID VEL VECTOR Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_TID_LIGHT_VELVEC_2", 6134, "RIO Indicator Lights", "RIO TID VEL VECTOR Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_HCU_LIGHT_TVIR_1", 6135, "RIO Indicator Lights", "RIO HCU IR/TV Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_HCU_LIGHT_TVIR_2", 6135, "RIO Indicator Lights", "RIO HCU IR/TV Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_HCU_LIGHT_RDR_1", 6136, "RIO Indicator Lights", "RIO HCU RDR Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_HCU_LIGHT_RDR_2", 6136, "RIO Indicator Lights", "RIO HCU RDR Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_HCU_LIGHT_DDD_1", 6137, "RIO Indicator Lights", "RIO HCU DDD CURSOR Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_HCU_LIGHT_DDD_2", 6137, "RIO Indicator Lights", "RIO HCU DDD CURSOR Light (green)", { color = Color.GREEN })
F_14:defineIndicatorLightZone1("RIO_HCU_LIGHT_TID_1", 6138, "RIO Indicator Lights", "RIO HCU TID CURSOR Light (red)", { color = Color.RED })
F_14:defineIndicatorLightZone2("RIO_HCU_LIGHT_TID_2", 6138, "RIO Indicator Lights", "RIO HCU TID CURSOR Light (green)", { color = Color.GREEN })

-- Gauges PLT
F_14:defineFloat("PLT_RADARALTI_NEEDLE", 103, { 0, 1 }, "PLT Gauges", "PILOT Radar Altimeter Needle")
F_14:defineFloat("PLT_RADARALTI_FLAG", 2124, { 0, 1 }, "PLT Gauges", "PILOT Radar Altimeter OFF Flag")
F_14:defineFloat("PLT_RADARALTI_POINTER", 4154, { 0, 1 }, "PLT Gauges", "PILOT Radar Altimeter Pointer")
F_14:defineFloat("PLT_AIRSPEED_NEEDLE", 2129, { 0, 1 }, "PLT Gauges", "PILOT Airspeed Inner Disc")
F_14:defineFloat("PLT_AIRSPEED_INNER", 2128, { 0, 1 }, "PLT Gauges", "PILOT Airspeed Number Disc")
F_14:defineFloat("PLT_AIRSPEED_POINTER1", 2125, { 0, 1 }, "PLT Gauges", "PILOT Airspeed Pointer 1")
F_14:defineFloat("PLT_AIRSPEED_POINTER2", 2126, { 0, 1 }, "PLT Gauges", "PILOT Airspeed Pointer 2")
F_14:defineFloat("PLT_ENGINE_RPM_L", 1057, { 0, 1 }, "PLT Gauges", "PILOT Engine RPM Left")
F_14:defineFloat("PLT_ENGINE_RPM_R", 1058, { 0, 1 }, "PLT Gauges", "PILOT Engine RPM Right")
F_14:defineFloat("PLT_ENGINE_TIT_L", 1059, { 0, 1 }, "PLT Gauges", "PILOT Engine TIT Left")
F_14:defineFloat("PLT_ENGINE_TIT_R", 1060, { 0, 1 }, "PLT Gauges", "PILOT Engine TIT Right")
F_14:defineFloat("PLT_ENGINE_FF_L", 1061, { 0, 1 }, "PLT Gauges", "PILOT Engine FF Left")
F_14:defineFloat("PLT_ENGINE_FF_R", 1062, { 0, 1 }, "PLT Gauges", "PILOT Engine FF Right")
F_14:defineFloat("PLT_ENGINE_OIL_PRESS_L", 1066, { 0, 1 }, "PLT Gauges", "PILOT Engine Oil Pressure Left")
F_14:defineFloat("PLT_ENGINE_OIL_PRESS_R", 1065, { 0, 1 }, "PLT Gauges", "PILOT Engine Oil Pressure Right")
F_14:defineFloat("PLT_ENGINE_NOZZLE_L", 1068, { 0, 1 }, "PLT Gauges", "PILOT Engine Nozzle Left")
F_14:defineFloat("PLT_ENGINE_NOZZLE_R", 1067, { 0, 1 }, "PLT Gauges", "PILOT Engine Nozzle Right")
F_14:defineFloat("PLT_CLOCK_H", 1096, { 0, 1 }, "PLT Gauges", "PILOT Clock Hours")
F_14:defineFloat("PLT_CLOCK_M", 1097, { 0, 1 }, "PLT Gauges", "PILOT Clock Minutes")
F_14:defineFloat("PLT_CLOCK_TS", 1098, { 0, 1 }, "PLT Gauges", "PILOT Clock Timer Seconds")
F_14:defineFloat("PLT_CLOCK_T", 1099, { 0, 1 }, "PLT Gauges", "PILOT Clock Timer")
F_14:defineFloat("PLT_CLOCK_TM", 2000, { 0, 1 }, "PLT Gauges", "PILOT Clock Timer Minutes")
F_14:defineFloat("PLT_SWEEP_MIN", 2047, { 0, 1 }, "PLT Gauges", "PILOT Wing Sweep Minimum Index")
F_14:defineFloat("PLT_SWEEP_COM", 2001, { 0, 1 }, "PLT Gauges", "PILOT Wing Sweep Commanded")
F_14:defineFloat("PLT_SWEEP_POS", 2002, { 0, 1 }, "PLT Gauges", "PILOT Wing Sweep Position")
F_14:defineFloat("PLT_SWEEP_FLAG_OFF", 15091, { 0, 1 }, "PLT Gauges", "PILOT Wing Sweep OFF Flag")
F_14:defineFloat("PLT_SWEEP_FLAG_AUTO", 15092, { 0, 1 }, "PLT Gauges", "PILOT Wing Sweep AUTO Flag")
F_14:defineFloat("PLT_SWEEP_FLAG_MAN", 15093, { 0, 1 }, "PLT Gauges", "PILOT Wing Sweep MAN Flag")
F_14:defineFloat("PLT_SWEEP_FLAG_EMER", 15094, { 0, 1 }, "PLT Gauges", "PILOT Wing Sweep EMER Flag")
F_14:defineFloat("PLT_SWEEP_FLAG_OVER", 15095, { 0, 1 }, "PLT Gauges", "PILOT Wing Sweep OVER Flag")
F_14:defineFloat("PLT_AOA_UNITS", 2003, { 0, 1 }, "PLT Gauges", "PILOT AOA Unit Slider")
F_14:defineFloat("PLT_AOA_UNITS_OFF", 16004, { 0, 1 }, "PLT Gauges", "PILOT AOA Unit OFF Flag")
F_14:defineFloat("PLT_ALTIMETER_NEEDLE", 104, { 0, 1 }, "PLT Gauges", "PILOT Altimeter Needle Barometric")
F_14:defineFloat("PLT_VSI_NEEDLE", 106, { -1, 1 }, "PLT Gauges", "PILOT Vertical Velocity Indicator Needle")
F_14:defineFloat("PLT_COMP_SYNC_NEEDLE", 412, { -1, 1 }, "PLT Gauges", "PILOT Compass Sync Indicator Needle") --(COMP Panel)
F_14:defineFloat("PLT_COMP_DIAL", 1026, { 0, 1 }, "PLT Gauges", "PILOT Compass Dial") --(COMP Panel)
F_14:defineFloat("PLT_ACCEL_METER_NEEDLE", 110, { -1, 1 }, "PLT Gauges", "PILOT Accelerometer Needle")
F_14:defineFloat("PLT_ALT_METER_10000", 112, { 0, 1 }, "PLT Gauges", "PILOT Altimeter 10000")
F_14:defineFloat("PLT_ALT_METER_1000", 262, { 0, 1 }, "PLT Gauges", "PILOT Altimeter 1000")
F_14:defineFloat("PLT_ALT_METER_100", 300, { 0, 1 }, "PLT Gauges", "PILOT Altimeter 100")
F_14:defineFloat("PLT_ALT_METER_SMALL_1", 301, { 0, 1 }, "PLT Gauges", "PILOT Altimeter HG 1000")
F_14:defineFloat("PLT_ALT_METER_SMALL_2", 302, { 0, 1 }, "PLT Gauges", "PILOT Altimeter 100")
F_14:defineFloat("PLT_ALT_METER_SMALL_3", 303, { 0, 1 }, "PLT Gauges", "PILOT Altimeter 10")
F_14:defineFloat("PLT_ALT_METER_SMALL_4", 304, { 0, 1 }, "PLT Gauges", "PILOT Altimeter 1")
F_14:defineFloat("PLT_ALT_METER_STBY", 305, { 0, 1 }, "PLT Gauges", "PILOT Altimeter Standby Flag")
F_14:defineFloat("PLT_HYD_PRESS_COMB", 1064, { 0, 1 }, "PLT Gauges", "PILOT Combined Hydraulic System Pressure Gauge")
F_14:defineFloat("PLT_HYD_PRESS_FLY", 1063, { 0, 1 }, "PLT Gauges", "PILOT Flight Hydraulic System Pressure Gauge")
F_14:defineFloat("PLT_HYD_SPOIL_FLAG", 1023, { 0, 1 }, "PLT Gauges", "PILOT Hydraulic Spoiler Flag")
F_14:defineFloat("PLT_HYD_EMERG_HI_FLAG", 1024, { 0, 1 }, "PLT Gauges", "PILOT Hydraulic Emergency HI Flag")
F_14:defineFloat("PLT_HYD_EMERG_LOW_FLAG", 1025, { 0, 1 }, "PLT Gauges", "PILOT Hydraulic Emergency LOW Flag")
F_14:defineFloat("PLT_GUN_LEAD_PLUSMINUS", 2273, { 0, 1 }, "PLT Gauges", "PILOT Gun Lead + / -")
F_14:defineFloat("PLT_ACCEL_METER_NEEDLE2", 15076, { -1, 1 }, "PLT Gauges", "PILOT Accelerometer Needle 2")
F_14:defineFloat("PLT_ACCEL_METER_NEEDLE3", 15077, { -1, 1 }, "PLT Gauges", "PILOT Accelerometer Needle 3")
F_14:defineFloat("PLT_HSD_BIT_INDICATOR", 15079, { 0, 1 }, "PLT Gauges", "PILOT HSD BIT Indicator Flag")
F_14:defineFloat("PLT_FUEL_AFT_L", 1054, { 0, 1 }, "PLT Gauges", "PILOT Fuel AFT & L")
F_14:defineFloat("PLT_FUEL_FWD_R", 1055, { 0, 1 }, "PLT Gauges", "PILOT Fuel FWD & R")
F_14:defineFloat("PLT_FUEL_LEFT_1K", 6510, { 0, 1 }, "PLT Gauges", "PILOT Fuel Left 1000")
F_14:defineFloat("PLT_FUEL_LEFT_100", 6511, { 0, 1 }, "PLT Gauges", "PILOT Fuel Left 100")
F_14:defineIntegerFromGetter("PLT_FUEL_LEFT_10", zero, 65535, "PLT Gauges", "PILOT Fuel Left 10") -- draw arg 6512; always visually 0 in-game
F_14:defineIntegerFromGetter("PLT_FUEL_LEFT_1", zero, 65535, "PLT Gauges", "PILOT Fuel Left 1") -- draw arg 6513; always visually 0 in-game
local function getPLTFuelLeft(dev0)
	return build_fuel_gauge_from_arguments(dev0, { 6511, 6510 })
end
F_14:defineIntegerFromGetter("PLT_FUEL_LEFT_DISP", getPLTFuelLeft, 2500, "PLT Gauges", "PILOT Fuel Left Display")

F_14:defineFloat("PLT_FUEL_RIGHT_1K", 6514, { 0, 1 }, "PLT Gauges", "PILOT Fuel Right 1000")
F_14:defineFloat("PLT_FUEL_RIGHT_100", 6515, { 0, 1 }, "PLT Gauges", "PILOT Fuel Right 100")
F_14:defineIntegerFromGetter("PLT_FUEL_RIGHT_10", zero, 65535, "PLT Gauges", "PILOT Fuel Right 10") -- draw arg 6516; always visually 0 in-game
F_14:defineIntegerFromGetter("PLT_FUEL_RIGHT_1", zero, 65535, "PLT Gauges", "PILOT Fuel Right 1") -- draw arg 6517; always visually 0 in-game
local function getPLTFuelRight(dev0)
	return build_fuel_gauge_from_arguments(dev0, { 6515, 6514 })
end
F_14:defineIntegerFromGetter("PLT_FUEL_RIGHT_DISP", getPLTFuelRight, 2500, "PLT Gauges", "PILOT Fuel Right Display")

F_14:defineFloat("PLT_FUEL_TOTAL_10K", 6027, { 0, 1 }, "PLT Gauges", "PILOT Fuel Total 10000")
F_14:defineFloat("PLT_FUEL_TOTAL_1K", 6011, { 0, 1 }, "PLT Gauges", "PILOT Fuel Total 1000")
F_14:defineFloat("PLT_FUEL_TOTAL_100", 6012, { 0, 1 }, "PLT Gauges", "PILOT Fuel Total 100")
F_14:defineIntegerFromGetter("PLT_FUEL_TOTAL_10", zero, 65535, "PLT Gauges", "PILOT Fuel Total 10") -- draw arg 6013; always visually 0 in-game
F_14:defineIntegerFromGetter("PLT_FUEL_TOTAL_1", zero, 65535, "PLT Gauges", "PILOT Fuel Total 1") -- draw arg 6014; always visually 0 in-game
local function getPLTFuelTotal(dev0)
	return build_fuel_gauge_from_arguments(dev0, { 6012, 6011, 6027 })
end
F_14:defineIntegerFromGetter("PLT_FUEL_TOTAL_DISP", getPLTFuelTotal, 25000, "PLT Gauges", "PILOT Fuel Total Display")

F_14:defineFloat("PLT_FUEL_BINGO_10K", 6020, { 0, 1 }, "PLT Gauges", "PILOT Fuel Bingo 10000")
F_14:defineFloat("PLT_FUEL_BINGO_1K", 6021, { 0, 1 }, "PLT Gauges", "PILOT Fuel Bingo 1000")
F_14:defineFloat("PLT_FUEL_BINGO_100", 6022, { 0, 1 }, "PLT Gauges", "PILOT Fuel Bingo 100")
F_14:defineIntegerFromGetter("PLT_FUEL_BINGO_10", zero, 65535, "PLT Gauges", "PILOT Fuel Bingo 10") -- draw arg 6023; always visually 0 in-game
F_14:defineIntegerFromGetter("PLT_FUEL_BINGO_1", zero, 65535, "PLT Gauges", "PILOT Fuel Bingo 1") -- draw arg 6024; always visually 0 in-game
F_14:defineFloat("PLT_AHRS_LAT_DIAL", 1026, { 0, 1 }, "PLT Gauges", "PILOT Compass LAT Correction Dial") --(COMP Panel)
F_14:defineFloat("PLT_ACM_TURN_IND", 6501, { -1, 1 }, "PLT Gauges", "PILOT ACM Turn Indicator")
F_14:defineFloat("PLT_ACM_SLIP_BALL", 6500, { -1, 1 }, "PLT Gauges", "PILOT ACM Slip Ball")
F_14:defineFloat("PLT_COMPBALL_HORIZONTAL", 6502, { 0, 1 }, "PLT Gauges", "PILOT Compassball Horizontal")
F_14:defineFloat("PLT_COMPBALL_VERTICAL", 6503, { -1, 1 }, "PLT Gauges", "PILOT Compassball Vertical")
F_14:defineFloat("PLT_GEAR_NOSE_OFF", 8300, { 0, 1 }, "PLT Gauges", "PILOT Nose Gear OFF Flag")
F_14:defineFloat("PLT_GEAR_NOSE_IND", 8301, { 0, 1 }, "PLT Gauges", "PILOT Nose Gear Indicator")
F_14:defineFloat("PLT_GEAR_L_OFF", 8303, { 0, 1 }, "PLT Gauges", "PILOT Left Gear OFF Flag")
F_14:defineFloat("PLT_GEAR_L_IND", 8302, { 0, 1 }, "PLT Gauges", "PILOT Left Gear Indicator")
F_14:defineFloat("PLT_GEAR_R_OFF", 8304, { 0, 1 }, "PLT Gauges", "PILOT Right Gear OFF Flag")
F_14:defineFloat("PLT_GEAR_R_IND", 8305, { 0, 1 }, "PLT Gauges", "PILOT Right Gear Indicator")
F_14:defineFloat("PLT_SPDBRK_OFF", 8306, { 0, 1 }, "PLT Gauges", "PILOT Speedbrake OFF Flag")
F_14:defineFloat("PLT_SPDBRK_IND", 8307, { 0, 1 }, "PLT Gauges", "PILOT Speedbrake Indicator")
F_14:defineFloat("PLT_SPDBRK_FULL", 8308, { 0, 1 }, "PLT Gauges", "PILOT Speedbrake Full Indicator")
F_14:defineFloat("PLT_SLATS_OFF", 8309, { 0, 1 }, "PLT Gauges", "PILOT Slats OFF Flag")
F_14:defineFloat("PLT_SLATS_IND", 8310, { 0, 1 }, "PLT Gauges", "PILOT Slats Indicator")
F_14:defineFloat("PLT_FLAPS_IND", 8311, { 0, 1 }, "PLT Gauges", "PILOT Flaps Indicator")
F_14:defineFloat("PLT_SPOILER_DN_OL", 8315, { 0, 1 }, "PLT Gauges", "PILOT Spoiler DN Outer Left")
F_14:defineFloat("PLT_SPOILER_DN_IL", 8316, { 0, 1 }, "PLT Gauges", "PILOT Spoiler DN Inner Left")
F_14:defineFloat("PLT_SPOILER_DN_OR", 8318, { 0, 1 }, "PLT Gauges", "PILOT Spoiler DN Outer Right")
F_14:defineFloat("PLT_SPOILER_DN_IR", 8317, { 0, 1 }, "PLT Gauges", "PILOT Spoiler DN Outer Right")
F_14:defineFloat("PLT_SPOILER_IND_OL", 8319, { 0, 1 }, "PLT Gauges", "PILOT Spoiler Indicator Outer Left")
F_14:defineFloat("PLT_SPOILER_IND_IL", 8320, { 0, 1 }, "PLT Gauges", "PILOT Spoiler Indicator Inner Left")
F_14:defineFloat("PLT_SPOILER_IND_OR", 8322, { 0, 1 }, "PLT Gauges", "PILOT Spoiler Indicator Outer Right")
F_14:defineFloat("PLT_SPOILER_IND_IR", 8321, { 0, 1 }, "PLT Gauges", "PILOT Spoiler Indicator Inner Right")
F_14:defineFloat("PLT_STABI_IND_L", 1090, { 0, 1 }, "PLT Gauges", "PILOT Stabilisator Indicator Left")
F_14:defineFloat("PLT_STABI_IND_R", 1091, { 0, 1 }, "PLT Gauges", "PILOT Stabilisator Indicator Right")
F_14:defineFloat("PLT_RUDDER_IND_L", 1092, { 0, 1 }, "PLT Gauges", "PILOT Rudder Indicator Left")
F_14:defineFloat("PLT_RUDDER_IND_R", 1093, { 0, 1 }, "PLT Gauges", "PILOT Rudder Indicator Right")
F_14:defineFloat("PLT_COMPBALL_ROLL", 15097, { -1, 1 }, "PLT Gauges", "PILOT Compassball Roll")
F_14:defineFloat("PLT_BRAKE_PRESS_L", 9260, { 0, 1 }, "PLT Gauges", "PILOT Brake Pressure Left")
F_14:defineFloat("PLT_BRAKE_PRESS_R", 9260, { 0, 1 }, "PLT Gauges", "PILOT Brake Pressure Right")
F_14:defineFloat("PLT_STDBYAI_OFF_FLAG", 19100, { 0, 1 }, "PLT Gauges", "PILOT Standby ADI Off Flag")
F_14:defineFloat("PLT_COMP_RING", 19109, { 0, 1 }, "PLT Gauges", "PILOT Compass Ring")
F_14:defineFloat("PLT_COMP_FLAG", 19105, { 0, 1 }, "PLT Gauges", "PILOT Compass OFF Flag")
F_14:defineFloat("PLT_COMP_NEEDLE_TACAN", 699, { 0, 1 }, "PLT Gauges", "PILOT Compass TACAN Needle")
F_14:defineFloat("PLT_COMP_NEEDLE_ADF", 700, { 0, 1 }, "PLT Gauges", "PILOT Compass ADF Needle")
F_14:defineFloat("PLT_COMP_ROLLER1", 702, { 0, 1 }, "PLT Gauges", "PILOT Compass Roller 1")
F_14:defineFloat("PLT_COMP_ROLLER2", 703, { 0, 1 }, "PLT Gauges", "PILOT Compass Roller 2")
F_14:defineFloat("PLT_COMP_ROLLER3", 704, { 0, 1 }, "PLT Gauges", "PILOT Compass Roller 3")
F_14:defineFloat("PLT_CABIN_PRESS", 935, { 0, 1 }, "PLT Gauges", "PILOT Cabin Pressure Needle")
F_14:defineFloat("PLT_LIQU_OXY_FLAG", 952, { 0, 1 }, "PLT Gauges", "PILOT Liquid Oxygen OFF Flag")
F_14:defineFloat("PLT_STDBYAI_PITCH", 3001, { -1, 1 }, "PLT Gauges", "PILOT Standby ADI Pitch")
F_14:defineFloat("PLT_STDBYAI_ROLL", 3002, { -1, 1 }, "PLT Gauges", "PILOT Standby ADI Roll")
F_14:defineFloat("PLT_AMMO_100", 4060, { 0, 1 }, "PLT Gauges", "PILOT Ammo 100")
F_14:defineFloat("PLT_AMMO_10", 4061, { 0, 1 }, "PLT Gauges", "PILOT Ammo 10")
F_14:defineFloat("PLT_AMMO_1", 4062, { 0, 1 }, "PLT Gauges", "PILOT Ammo 1")
local function getAmmo(dev0)
	return Module.build_gauge_from_arguments(dev0, { 4062, 4061, 4060 })
end
F_14:defineIntegerFromGetter("PLT_AMMO_DISP", getAmmo, 690, "PLT Gauges", "PILOT Ammo Display")

F_14:defineFloat("PLT_GUN_LEAD_100", 2270, { 0, 1 }, "PLT Gauges", "PILOT Gun Lead 100")
F_14:defineFloat("PLT_GUN_LEAD_10", 2271, { 0, 1 }, "PLT Gauges", "PILOT Gun Lead 10")
F_14:defineFloat("PLT_GUN_LEAD_1", 2272, { 0, 1 }, "PLT Gauges", "PILOT Gun Lead 1")
local function getGunLead(dev0)
	return Module.build_gauge_from_arguments(dev0, { 2272, 2271, 2270 })
end
F_14:defineIntegerFromGetter("PLT_GUN_LEAD_DISP", getGunLead, 263, "PLT Gauges", "PILOT Gun Lead Display")
F_14:defineFloat("PLT_WEAPON_STORE_1A", 9221, { 0, 1 }, "PLT Gauges", "PILOT Weapon Store 1A")
F_14:defineFloat("PLT_WEAPON_STORE_1B", 9222, { 0, 1 }, "PLT Gauges", "PILOT Weapon Store 1B")
F_14:defineFloat("PLT_WEAPON_STORE_3", 9223, { 0, 1 }, "PLT Gauges", "PILOT Weapon Store 3")
F_14:defineFloat("PLT_WEAPON_STORE_4", 9224, { 0, 1 }, "PLT Gauges", "PILOT Weapon Store 4")
F_14:defineFloat("PLT_WEAPON_STORE_5", 9225, { 0, 1 }, "PLT Gauges", "PILOT Weapon Store 5")
F_14:defineFloat("PLT_WEAPON_STORE_6", 9226, { 0, 1 }, "PLT Gauges", "PILOT Weapon Store 6")
F_14:defineFloat("PLT_WEAPON_STORE_8B", 9227, { 0, 1 }, "PLT Gauges", "PILOT Weapon Store 8B")
F_14:defineFloat("PLT_WEAPON_STORE_8A", 9228, { 0, 1 }, "PLT Gauges", "PILOT Weapon Store 8A")

-- Gauges RIO
F_14:defineFloat("RIO_AIRSPEED_NEEDLE", 250, { 0, 1 }, "RIO Gauges", "RIO Airspeed Inner Disc")
F_14:defineFloat("RIO_AIRSPEED_INNER", 251, { 0, 1 }, "RIO Gauges", "RIO Airspeed Number Disc")
F_14:defineFloat("RIO_AIRSPEED_POINTER1", 252, { 0, 1 }, "RIO Gauges", "RIO Airspeed Pointer 1")
F_14:defineFloat("RIO_AIRSPEED_POINTER2", 253, { 0, 1 }, "RIO Gauges", "RIO Airspeed Pointer 2")
F_14:defineFloat("RIO_CMDS_CHAFF_COUNT_10", 392, { 0, 1 }, "RIO Gauges", "RIO CMDS Chaff Counter 10")
F_14:defineFloat("RIO_CMDS_CHAFF_COUNT_1", 393, { 0, 1 }, "RIO Gauges", "RIO CMDS Chaff Counter 1")
local function getChaffCount(dev0)
	return Module.build_gauge_from_arguments(dev0, { 393, 392 })
end
F_14:defineIntegerFromGetter("RIO_CMDS_CHAFFCNT_DISPLAY", getChaffCount, 99, "CMDS", "RIO CMDS Chaff Counter Display")

F_14:defineFloat("RIO_CMDS_FLARE_COUNT_10", 394, { 0, 1 }, "RIO Gauges", "RIO CMDS Flare Counter 10")
F_14:defineFloat("RIO_CMDS_FLARE_COUNT_1", 395, { 0, 1 }, "RIO Gauges", "RIO CMDS Flare Counter 1")
local function getFlareCount(dev0)
	return Module.build_gauge_from_arguments(dev0, { 395, 394 })
end
F_14:defineIntegerFromGetter("RIO_CMDS_FLARECNT_DISPLAY", getFlareCount, 99, "CMDS", "RIO CMDS Flare Counter Display")

F_14:defineFloat("RIO_CMDS_JAMM_COUNT_10", 396, { 0, 1 }, "RIO Gauges", "RIO CMDS Jammer Counter 10")
F_14:defineFloat("RIO_CMDS_JAMM_COUNT_1", 397, { 0, 1 }, "RIO Gauges", "RIO CMDS Jammer Counter 1")
local function getJammerCount(dev0)
	return Module.build_gauge_from_arguments(dev0, { 397, 396 })
end
F_14:defineIntegerFromGetter("RIO_CMDS_JAMMCNT_DISPLAY", getJammerCount, 99, "CMDS", "RIO CMDS Jammer Counter Display")

F_14:defineFloat("RIO_TACAN_COMAND_IND", 414, { 0, 1 }, "RIO Gauges", "RIO TACAN Command Indicator")
F_14:defineFloat("RIO_ELEVATION_RADAR", 2121, { -1, 1 }, "RIO Gauges", "RIO Radar Elevation Arrow")
F_14:defineFloat("RIO_ELEVATION_TCS", 2122, { -1, 1 }, "RIO Gauges", "RIO TCS Elevation Arrow")
F_14:defineFloat("RIO_CLOCK_H", 4150, { 0, 1 }, "RIO Gauges", "RIO Clock Hours")
F_14:defineFloat("RIO_CLOCK_M", 4151, { 0, 1 }, "RIO Gauges", "RIO Clock Minutes")
F_14:defineFloat("RIO_CLOCK_TS", 4152, { 0, 1 }, "RIO Gauges", "RIO Clock Timer Seconds")
F_14:defineFloat("RIO_CLOCK_T", 4153, { 0, 1 }, "RIO Gauges", "RIO Clock Timer")
F_14:defineFloat("RIO_ALTIMETER_NEEDLE", 20104, { 0, 1 }, "RIO Gauges", "RIO Altimeter Needle Barometric")
F_14:defineFloat("RIO_FUEL_TOTAL_10K", 2117, { 0, 1 }, "RIO Gauges", "RIO Fuel Total 10000")
F_14:defineFloat("RIO_FUEL_TOTAL_1K", 2118, { 0, 1 }, "RIO Gauges", "RIO Fuel Total 1000")
F_14:defineFloat("RIO_FUEL_TOTAL_100", 2119, { 0, 1 }, "RIO Gauges", "RIO Fuel Total 100")
F_14:defineIntegerFromGetter("RIO_FUEL_TOTAL_10", zero, 65535, "RIO Gauges", "RIO Fuel Total 10")
F_14:defineIntegerFromGetter("RIO_FUEL_TOTAL_1", zero, 65535, "RIO Gauges", "RIO Fuel Total 1")
local function getRIOFuelTotal(dev0)
	return build_fuel_gauge_from_arguments(dev0, { 2119, 2118, 2117 })
end
F_14:defineIntegerFromGetter("RIO_FUEL_TOTAL_DISP", getRIOFuelTotal, 25000, "RIO Gauges", "RIO Fuel Total Display")

F_14:defineFloat("RIO_STDBYAI_OFF_FLAG", 19900, { 0, 1 }, "RIO Gauges", "RIO Standby ADI Off Flag")
F_14:defineFloat("RIO_STDBYAI_PITCH", 3333, { -1, 1 }, "RIO Gauges", "RIO Standby ADI Pitch")
F_14:defineFloat("RIO_STDBYAI_ROLL", 19901, { -1, 1 }, "RIO Gauges", "RIO Standby ADI Roll")
F_14:defineFloat("RIO_ALT_METER_10000", 20112, { 0, 1 }, "RIO Gauges", "RIO Altimeter 10000")
F_14:defineFloat("RIO_ALT_METER_1000", 20262, { 0, 1 }, "RIO Gauges", "RIO Altimeter 1000")
F_14:defineFloat("RIO_ALT_METER_100", 20300, { 0, 1 }, "RIO Gauges", "RIO Altimeter 100")
F_14:defineFloat("RIO_ALT_METER_SMALL_1", 20301, { 0, 1 }, "RIO Gauges", "RIO Altimeter HG 1000")
F_14:defineFloat("RIO_ALT_METER_SMALL_2", 20302, { 0, 1 }, "RIO Gauges", "RIO Altimeter 100")
F_14:defineFloat("RIO_ALT_METER_SMALL_3", 20303, { 0, 1 }, "RIO Gauges", "RIO Altimeter 10")
F_14:defineFloat("RIO_ALT_METER_SMALL_4", 20304, { 0, 1 }, "RIO Gauges", "RIO Altimeter 1")
F_14:defineFloat("RIO_ALT_METER_STBY", 20305, { 0, 1 }, "RIO Gauges", "RIO Altimeter Standby Flag")
F_14:defineFloat("RIO_COMP_RING", 29109, { 0, 1 }, "RIO Gauges", "RIO Compass Ring")
F_14:defineFloat("RIO_COMP_FLAG", 29105, { 0, 1 }, "RIO Gauges", "RIO Compass OFF Flag")
F_14:defineFloat("RIO_COMP_NEEDLE_TACAN", 20699, { 0, 1 }, "RIO Gauges", "RIO Compass TACAN Needle")
F_14:defineFloat("RIO_COMP_NEEDLE_ADF", 20700, { 0, 1 }, "RIO Gauges", "RIO Compass ADF Needle")
F_14:defineFloat("RIO_COMP_ROLLER1", 705, { 0, 1 }, "RIO Gauges", "RIO Compass Roller 1")
F_14:defineFloat("RIO_COMP_ROLLER2", 706, { 0, 1 }, "RIO Gauges", "RIO Compass Roller 2")
F_14:defineFloat("RIO_COMP_ROLLER3", 707, { 0, 1 }, "RIO Gauges", "RIO Compass Roller 3")
F_14:defineFloat("RIO_DDD_RANGE_ROLLER", 6100, { 0, 1 }, "RIO Gauges", "RIO DDD Range Roller")
F_14:defineFloat("RIO_TID_SRC_ROLLER", 6101, { 0, 1 }, "RIO Gauges", "RIO TID Readout SRC Roller")
F_14:defineFloat("RIO_DDD_RADAR_MODE", 6102, { 0, 1 }, "RIO Gauges", "RIO DDD Radar Mode Gauge")
F_14:defineFloat("RIO_TID_STEER_ROLLER", 6103, { 0, 1 }, "RIO Gauges", "RIO TID Steering Roller")
F_14:defineFloat("RIO_RECORD_MIN_HI", 11600, { 0, 1 }, "RIO Gauges", "RIO Record Minutes HI")
F_14:defineFloat("RIO_RECORD_MIN_MED", 11601, { 0, 1 }, "RIO Gauges", "RIO Record Minutes MED")
F_14:defineFloat("RIO_RECORD_MIN_LOW", 11602, { 0, 1 }, "RIO Gauges", "RIO Record Minutes LOW")

F_14:defineFloat("CANOPY_POS", 403, { 0, 1 }, "Cockpit", "Canopy Position")

F_14:defineString("PLT_UHF_REMOTE_DISP", function(_)
	return get_radio_display(indicators.PLT_UHF_REMOTE)
end, 7, "UHF 1", "PILOT UHF ARC-159 Radio Remote Display")
F_14:defineString("RIO_UHF_REMOTE_DISP", function(_)
	return get_radio_display(indicators.RIO_UHF_REMOTE)
end, 7, "UHF 1", "RIO UHF ARC-159 Radio Remote Display")
F_14:defineString("PLT_VUHF_REMOTE_DISP", function(_)
	return get_radio_display(indicators.PLT_VUHF_REMOTE)
end, 7, "VUHF", "PILOT VHF/UHF ARC-182 Radio Remote Display")

local function get_hud_mode(dev0)
	local hud_mode = "1"

	if dev0:get_argument_value(1014) == 1 then --Cruise
		hud_mode = "2"
	elseif dev0:get_argument_value(1013) == 1 then --A2A
		hud_mode = "3"
	elseif dev0:get_argument_value(1012) == 1 then --A2G
		hud_mode = "4"
	elseif dev0:get_argument_value(1011) == 1 then --Landing
		hud_mode = "5"
	end

	return hud_mode
end

F_14:defineString("PLT_HUD_MODE", get_hud_mode, 1, "Display", "PILOT HUD Mode (string)")
F_14:defineString("PLT_STEER_MODE", function()
	return steer_mode
end, 1, "Display", "PILOT STEER Mode (string)")

local function get_airsource_mode(dev0)
	local airsource_mode = "5"

	if dev0:get_argument_value(929) == 1 then --RAM
		airsource_mode = "1"
	elseif dev0:get_argument_value(930) == 1 then --LEFT
		airsource_mode = "2"
	elseif dev0:get_argument_value(931) == 1 then --RIGHT
		airsource_mode = "3"
	elseif dev0:get_argument_value(932) == 1 then --BOTH
		airsource_mode = "4"
	end

	return airsource_mode
end

F_14:defineString("PLT_AIR_SOURCE_MODE", get_airsource_mode, 1, "Display", "PILOT Air Source Mode (string)")
F_14:defineString("HSD_TACAN_RANGE_S", function()
	return steer_mode == "1" and hsd_ind[16] or "00000"
end, 5, "HSD", "HSD TACAN Range Display (string)")
F_14:defineString("HSD_TACAN_CRS_S", function()
	return steer_mode == "1" and hsd_ind[17] or "000"
end, 3, "HSD", "HSD TACAN Course Display (string)")
F_14:defineString("HSD_MAN_CRS_S", function()
	return steer_mode == "5" and hsd_ind[14] or "000"
end, 3, "HSD", "HSD MAN Course Display (string)")
F_14:defineIntegerFromGetter("HSD_TACAN_CRS", function()
	return steer_mode == "1" and tonumber(hsd_ind[17]) or 0
end, 360, "HSD", "HSD TACAN Course Display")
F_14:defineIntegerFromGetter("HSD_MAN_CRS", function()
	return steer_mode == "5" and tonumber(hsd_ind[14]) or 0
end, 360, "HSD", "HSD MAN Course Display")

F_14:defineToggleSwitch("PLT_HUDCAM", devices.COCKPITMECHANICS, 3756, 3490, "Cockpit Mechanics", "PILOT Hide Guncam")
F_14:definePotentiometer("RIO_TCS_TRIM_AZI", devices.TCS, 3750, 85, { 0, 1 }, "TCS", "RIO TCS Trim Azimuth")
F_14:definePotentiometer("RIO_TCS_TRIM_ELE", devices.TCS, 3751, 86, { 0, 1 }, "TCS", "RIO TCS Trim Elevation")

-- Fire System
F_14:definePushButton("PLT_FIRE_EX_BOTTLE_L", devices.FIRE, 3059, 15083, "Fire System", "PILOT Fire Ext Bottle - Left")
F_14:definePushButton("PLT_FIRE_EX_BOTTLE_R", devices.FIRE, 3060, 15082, "Fire System", "PILOT Fire Ext Bottle - Right")

F_14:defineIndicatorLight("RIO_MCB_R_LIGHT", 13130, "RIO F-14A Indicator Lights", "RIO MCB Panel Right Test Light (F-14A)", { color = Color.RED })
F_14:defineIndicatorLight("RIO_MCB_L_LIGHT", 13131, "RIO F-14A Indicator Lights", "RIO MCB Panel Left Test Light (F-14A)", { color = Color.RED })
F_14:defineToggleSwitch("RIO_MCOMP_BYPASS", devices.ENGINE, 3761, 13132, "F-14A Engine", "RIO Mid Compression Bypass Test (F-14A)")

F_14:defineToggleSwitch("PLT_GEAR_DN_LK_OVER", devices.GEARHOOK, 3017, 633, "Gear", "PILOT Gear Down Lock Override")

--Externals
F_14:defineFloatFromDrawArgument("EXT_SPEED_BRAKE_RIGHT", 402, "External Aircraft Model", "Bottom Right Speed Brake")
F_14:defineFloatFromDrawArgument("EXT_SPEED_BRAKE_LEFT", 401, "External Aircraft Model", "Bottom Left Speed Brake")
F_14:defineFloatFromDrawArgument("EXT_SPEED_BRAKE_TOP", 400, "External Aircraft Model", "Top Speed Brake")
F_14:defineFloatFromDrawArgument("EXT_REFUEL_PROBE", 22, "External Aircraft Model", "Fuel Probe")
F_14:defineBitFromDrawArgument("EXT_REFUEL_PROBE_LIGHT", 610, "External Aircraft Model", "Refuel Probe Light (red)")
F_14:defineBitFromDrawArgument("EXT_POSITION_LIGHTS_WINGS", 611, "External Aircraft Model", "Position Lights Wings (red/green)")
F_14:defineBitFromDrawArgument("EXT_POSITION_LIGHTS_BODY", 612, "External Aircraft Model", "Position Lights Body (red/green)")
F_14:defineBitFromDrawArgument("EXT_POSITION_LIGHT_TAIL", 613, "External Aircraft Model", "Tail Position Light (white)")
F_14:defineBitFromDrawArgument("EXT_POSITION_LIGHT_CHIN", 614, "External Aircraft Model", "Chinpod Position Light (red)")
F_14:defineFloatFromDrawArgument("EXT_FORMATION_LIGHTS", 200, "External Aircraft Model", "Formation Lights (yellow green)")
F_14:defineBitFromDrawArgument("EXT_ANTI_COL", 620, "External Aircraft Model", "Anticollision Lights")
F_14:defineBitFromDrawArgument("EXT_WOW_NOSE", 1, "External Aircraft Model", "Weight ON Wheels Nose Gear")
F_14:defineBitFromDrawArgument("EXT_WOW_RIGHT", 4, "External Aircraft Model", "Weight ON Wheels Right Gear")
F_14:defineBitFromDrawArgument("EXT_WOW_LEFT", 6, "External Aircraft Model", "Weight ON Wheels Left Gear")
F_14:defineFullRangeFloatFromExternalDrawArgument("EXT_YAW_STRING_LR", 2500, "External Aircraft Model", "YAW String Left/Right")
F_14:defineFloatFromExternalDrawArgument("EXT_YAW_STRING_UD", 2501, { 0.75, 1 }, "External Aircraft Model", "YAW String Up/Down")
F_14:defineFloatFromDrawArgument("EXT_POSITION_LIGHTS_BODY_D", 612, "External Aircraft Model", "Position Lights Body Dimmer (red/green)")
F_14:defineFloatFromDrawArgument("EXT_POSITION_LIGHTS_WINGS_D", 611, "External Aircraft Model", "Position Lights Wings Dimmer (red/green)")
F_14:defineFloatFromDrawArgument("EXT_HOOK", 1305, "External Aircraft Model", "Hook")
F_14:defineFloatFromDrawArgument("EXT_WING_POS_L", 404, "External Aircraft Model", "Wing Position Left")
F_14:defineFloatFromDrawArgument("EXT_WING_POS_R", 405, "External Aircraft Model", "Wing Position Right")

F_14:defineFloat("INTERNAL_FLOOD_RED_L", 1800, { 0, 1 }, "Cockpit Lights", "Flood Lights red")
F_14:defineFloat("INTERNAL_FLOOD_WHT_L", 1803, { 0, 1 }, "Cockpit Lights", "Flood Lights white")
F_14:defineFloat("INTERNAL_PLT_PANEL_L", 1801, { 1, 0 }, "Cockpit Lights", "Panel Lights (red) inverted")
F_14:definePushButton("PLT_VDI_FILTER", devices.VDI, 3234, 0, "HUD", "PILOT VDI Filter") --miss arg
F_14:definePushButton("RIO_DDD_FILTER", devices.RADAR, 3456, 0, "DDD", "RIO DDD Filter") --miss arg
F_14:defineFloat("PLT_EJECT_SEAT_SAVE", 2503, { 0, 1 }, "Cockpit", "PILOT Ejection Seat Safety")
F_14:defineFloat("RIO_EJECT_SEAT_SAVE", 2504, { 0, 1 }, "Cockpit", "RIO Ejection Seat Safety")
F_14:defineFloat("RIO_LANTIRN_PRESENT", 666, { 0, 1 }, "Cockpit", "RIO LANTIRN Present")
F_14:defineFloat("PLT_THROTTLE_POS_L", 753, { 0, 1 }, "Cockpit", "PILOT Left Throttle Position")
F_14:defineFloat("PLT_THROTTLE_POS_R", 752, { 0, 1 }, "Cockpit", "PILOT Right Throttle Position")
F_14:defineFloat("PLT_SWEEP_HANDLE_POS", 384, { 0, 1 }, "Cockpit", "PILOT Wing Sweep Handle Position")

local function getPLTFuelBingo(dev0)
	return build_fuel_gauge_from_arguments(dev0, { 6022, 6021, 6020 })
end
F_14:defineIntegerFromGetter("PLT_FUEL_BINGO_DISP", getPLTFuelBingo, 25000, "PLT Gauges", "PILOT Bingo Fuel Display")
F_14:defineFloat("PLT_LIQU_OXY_NEEDLE", 951, { 0, 1 }, "PLT Gauges", "PILOT Liquid Oxygen Gauge Needle")
F_14:defineIndicatorLight("PLT_LIQU_OXY_FLAG_LIGHT", 952, "Gauges as Light", "PILOT Liquid Oxygen Gauge Flag as Light")
F_14:definePotentiometer("PLT_MIRROR_TOP", devices.COCKPITMECHANICS, 3858, 258, { 0, 1 }, "Cockpit Mechanics", "PILOT Adjust Top Mirror")
F_14:definePotentiometer("PLT_MIRROR_L", devices.COCKPITMECHANICS, 3859, 256, { 0, 1 }, "Cockpit Mechanics", "PILOT Adjust Left Mirror")
F_14:definePotentiometer("PLT_MIRROR_R", devices.COCKPITMECHANICS, 3860, 257, { 0, 1 }, "Cockpit Mechanics", "PILOT Adjust Right Mirror")
F_14:definePotentiometer("RIO_MIRROR_TOP", devices.COCKPITMECHANICS, 3857, 46, { 0, 1 }, "Cockpit Mechanics", "RIO Adjust Top Mirror")

F_14:defineReadWriteRadio("UHF_FREQ", devices.ARC159, 7, 3, 1000, "UHF Radio")
F_14:defineReadWriteRadio("VUHF_FREQ", devices.ARC182, 7, 3, 1000, "VUHF Radio")

--- @type number[]
local airframe_values = {}

F_14:addExportHook(function()
	local dev6 = GetDevice(6)

	if not dev6 then
		airframe_values = {}
		return
	end

	-- this method does exist on this device and is the only way to get data from the device
	---@diagnostic disable-next-line: undefined-field
	airframe_values = dev6:get_values()
end)

F_14:defineIntegerFromGetter("BUFFET", function()
	return Module.valueConvert(airframe_values[1], { 0, 1 }, { 0, 65535 })
end, 65535, "Airframe", "How much the aircraft is shaking")
F_14:defineIntegerFromGetter("AFTERBURNER_LEFT", function()
	return Module.valueConvert(airframe_values[2], { 0, 1 }, { 0, 65535 })
end, 65535, "Airframe", "Left afterburner position")
F_14:defineIntegerFromGetter("AFTERBURNER_RIGHT", function()
	return Module.valueConvert(airframe_values[3], { 0, 1 }, { 0, 65535 })
end, 65535, "Airframe", "Right afterburner position")
F_14:reserveIntValue(65535) -- todo: rolling speed (determine limits)
F_14:defineIntegerFromGetter("CATAPULTING", function()
	return airframe_values[5]
end, 1, "Airframe", "Whether the aircraft is catapulting")
F_14:reserveIntValue(65535) -- todo: pitch acceleration (determine limits)
F_14:reserveIntValue(65535) -- todo: roll acceleration (determine limits)
F_14:reserveIntValue(65535) -- todo: yaw acceleration (determine limits)
F_14:defineIntegerFromGetter("IS_F14A", function()
	return airframe_values[9]
end, 1, "Airframe", "Whether the aircraft is the A-model")
F_14:defineIntegerFromGetter("AFTERBURNER_ZONE_LEFT", function()
	return airframe_values[10]
end, 65535, "Airframe", "Left afterburner zone")
F_14:defineIntegerFromGetter("AFTERBURNER_ZONE_RIGHT", function()
	return airframe_values[11]
end, 5, "Airframe", "Right afterburner zone")

F_14:definePushButton("RIO_MASTER_CAUTION_RESET", devices.WARNINGLIGHTS, 3057, 9229, "Weapons Panel", "RIO Master Caution Reset")

-- Jester
local PILOT_JESTER_WHEEL = "PLT Jester Wheel"

F_14:defineInputOnlyPushButtonWithValues("PLT_JESTER_MENU_TOGGLE", devices.JESTERAI, 3550, 1, -1, PILOT_JESTER_WHEEL, "Toggle Menu")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_1", devices.JESTERAI, 3551, PILOT_JESTER_WHEEL, "Command 1")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_2", devices.JESTERAI, 3552, PILOT_JESTER_WHEEL, "Command 2")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_3", devices.JESTERAI, 3553, PILOT_JESTER_WHEEL, "Command 3")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_4", devices.JESTERAI, 3554, PILOT_JESTER_WHEEL, "Command 4")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_5", devices.JESTERAI, 3555, PILOT_JESTER_WHEEL, "Command 5")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_6", devices.JESTERAI, 3556, PILOT_JESTER_WHEEL, "Command 6")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_7", devices.JESTERAI, 3557, PILOT_JESTER_WHEEL, "Command 7")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_8", devices.JESTERAI, 3558, PILOT_JESTER_WHEEL, "Command 8")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_CHECK", devices.JESTERAI, 3669, PILOT_JESTER_WHEEL, "Check")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_LC", devices.JESTERAI, 3670, PILOT_JESTER_WHEEL, "Loud and Clear")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_MENU_CLOSE", devices.JESTERAI, 3725, PILOT_JESTER_WHEEL, "Close Menu")

local PILOT_JESTER_NAV_COMMANDS = "PLT Jester Nav Commands"

F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_NAV_SP_1", devices.JESTERAI, 3566, PILOT_JESTER_NAV_COMMANDS, "Set Steerpoint SP 1")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_NAV_SP_2", devices.JESTERAI, 3567, PILOT_JESTER_NAV_COMMANDS, "Set Steerpoint SP 2")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_NAV_SP_3", devices.JESTERAI, 3568, PILOT_JESTER_NAV_COMMANDS, "Set Steerpoint SP 3")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_NAV_FIXED_POINT", devices.JESTERAI, 3569, PILOT_JESTER_NAV_COMMANDS, "Set Steerpoint Fixed Point")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_NAV_IP", devices.JESTERAI, 3570, PILOT_JESTER_NAV_COMMANDS, "Set Steerpoint Initial Point")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_NAV_TARGET", devices.JESTERAI, 3571, PILOT_JESTER_NAV_COMMANDS, "Set Steerpoint Surface Target")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_NAV_HOME", devices.JESTERAI, 3572, PILOT_JESTER_NAV_COMMANDS, "Set Steerpoint Home Base")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_NAV_MAN", devices.JESTERAI, 3573, PILOT_JESTER_NAV_COMMANDS, "Set Steerpoint Man")

local PILOT_JESTER_RADAR_COMMANDS = "PLT Jester Radar Commands"

F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_VSL_HIGH", devices.JESTERAI, 3574, PILOT_JESTER_RADAR_COMMANDS, "VSL High")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_VSL_LOW", devices.JESTERAI, 3575, PILOT_JESTER_RADAR_COMMANDS, "VSL Low")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_STT_MODE", devices.JESTERAI, 3576, PILOT_JESTER_RADAR_COMMANDS, "Toggle PD-STT or P-STT")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_BREAK_LOCK", devices.JESTERAI, 3577, PILOT_JESTER_RADAR_COMMANDS, "Break Lock")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_RANGE_AUTO", devices.JESTERAI, 3578, PILOT_JESTER_RADAR_COMMANDS, "Range Auto")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_RANGE_25", devices.JESTERAI, 3579, PILOT_JESTER_RADAR_COMMANDS, "Range 25")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_RANGE_50", devices.JESTERAI, 3580, PILOT_JESTER_RADAR_COMMANDS, "Range 50")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_RANGE_100", devices.JESTERAI, 3581, PILOT_JESTER_RADAR_COMMANDS, "Range 100")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_RANGE_200", devices.JESTERAI, 3582, PILOT_JESTER_RADAR_COMMANDS, "Range 200")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_RANGE_400", devices.JESTERAI, 3583, PILOT_JESTER_RADAR_COMMANDS, "Range 400")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_LOCK_AHEAD", devices.JESTERAI, 3584, PILOT_JESTER_RADAR_COMMANDS, "STT Lock Ahead")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_LOCK_AHEAD_ENEMY", devices.JESTERAI, 3585, PILOT_JESTER_RADAR_COMMANDS, "STT Lock Enemy Ahead")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_LOCK_AHEAD_FRIENDLY", devices.JESTERAI, 3586, PILOT_JESTER_RADAR_COMMANDS, "STT Lock Friendly Ahead")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_GROUND_STABILIZE", devices.JESTERAI, 3587, PILOT_JESTER_RADAR_COMMANDS, "Ground Stabilize")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_AIRCRAFT_STABILIZE", devices.JESTERAI, 3588, PILOT_JESTER_RADAR_COMMANDS, "Aircraft Stabilize")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_RADAR_TWS", devices.JESTERAI, 3589, PILOT_JESTER_RADAR_COMMANDS, "TWS Mode")
F_14:defineInputOnlyPushButtonNoOff("PLT_JESTER_COMMAND_RADAR_RWS", devices.JESTERAI, 3590, PILOT_JESTER_RADAR_COMMANDS, "RWS Mode")

-- Iceman
local RIO_ICEMAN_WHEEL = "RIO Iceman Wheel"

F_14:defineInputOnlyPushButtonWithValues("RIO_ICEMAN_MENU_TOGGLE", devices.JESTERAI, 3550, 1, -1, RIO_ICEMAN_WHEEL, "Toggle Menu")
F_14:defineInputOnlyPushButtonNoOff("RIO_ICEMAN_COMMAND_1", devices.JESTERAI, 3551, RIO_ICEMAN_WHEEL, "Command 1")
F_14:defineInputOnlyPushButtonNoOff("RIO_ICEMAN_COMMAND_2", devices.JESTERAI, 3552, RIO_ICEMAN_WHEEL, "Command 2")
F_14:defineInputOnlyPushButtonNoOff("RIO_ICEMAN_COMMAND_3", devices.JESTERAI, 3553, RIO_ICEMAN_WHEEL, "Command 3")
F_14:defineInputOnlyPushButtonNoOff("RIO_ICEMAN_COMMAND_4", devices.JESTERAI, 3554, RIO_ICEMAN_WHEEL, "Command 4")
F_14:defineInputOnlyPushButtonNoOff("RIO_ICEMAN_COMMAND_5", devices.JESTERAI, 3555, RIO_ICEMAN_WHEEL, "Command 5")
F_14:defineInputOnlyPushButtonNoOff("RIO_ICEMAN_COMMAND_6", devices.JESTERAI, 3556, RIO_ICEMAN_WHEEL, "Command 6")
F_14:defineInputOnlyPushButtonNoOff("RIO_ICEMAN_COMMAND_7", devices.JESTERAI, 3557, RIO_ICEMAN_WHEEL, "Command 7")
F_14:defineInputOnlyPushButtonNoOff("RIO_ICEMAN_COMMAND_8", devices.JESTERAI, 3558, RIO_ICEMAN_WHEEL, "Command 8")
F_14:defineInputOnlyPushButtonNoOff("RIO_ICEMAN_MENU_CLOSE", devices.JESTERAI, 3725, RIO_ICEMAN_WHEEL, "Close Menu")

F_14:defineString("RIO_VUHF_DISP", function(_)
	return get_radio_display(indicators.RIO_VUHF)
end, 7, "VUHF", "RIO VHF/UHF ARC-182 Radio Display")

F_14:defineInputOnlyPushButtonNoOff("CANOPY_TOGGLE", devices.COCKPITMECHANICS, 3183, "Cockpit", "Canopy Open/Close")
F_14:defineInputOnlyPushButtonNoOff("SALUTE", devices.GEARHOOK, 3023, "Communications", "Salute")
F_14:defineInputOnlyPushButtonNoOff("ON_THE_BALL", devices.ICS, 3749, "Communications", "Tomcat on the Ball")

-- Pilot F14A-Early TONE VOLUME Panel
F_14:definePotentiometer("PLT_ALR45_VOL", devices.RWR_INTERFACE, 3880, 2046, { 0, 1 }, "Volume Panel", "PILOT ALR-45 Volume")
F_14:definePotentiometer("PLT_ALR50_VOL", devices.RWR_INTERFACE, 3881, 2050, { 0, 1 }, "Volume Panel", "PILOT ALR-50 Volume")

-- RWR Control Panel ALR-45/50
local ALR_45_50 = "ALR-45/50 RWR Control Panel"

F_14:defineSpringloaded_3PosTumb("RIO_RWR_ALR45_LOW_BAND", devices.RWR_INTERFACE, 3869, 3869, 154, ALR_45_50, "LOW Band Switch", { positions = { "DEFEAT", "NORM", "BYPASS" } })
F_14:defineSpringloaded_3PosTumb("RIO_RWR_ALR45_MID_BAND", devices.RWR_INTERFACE, 3870, 3870, 178, ALR_45_50, "MID Band Switch", { positions = { "DEFEAT", "NORM", "BYPASS" } })
F_14:defineSpringloaded_3PosTumb("RIO_RWR_ALR45_HIGH_BAND", devices.RWR_INTERFACE, 3871, 3871, 155, ALR_45_50, "HIGH Band Switch", { positions = { "DEFEAT", "NORM", "BYPASS" } })
F_14:defineToggleSwitch("RIO_RWR_ALR45_AAA", devices.RWR_INTERFACE, 3872, 173, ALR_45_50, "AAA Switch", { positions = { "DEFEAT", "NORM" } })
F_14:definePotentiometer("RIO_RWR_ALR45_VOL", devices.RWR_INTERFACE, 3873, 158, { 0, 1 }, ALR_45_50, "ALR-45 Volume")
F_14:definePotentiometer("RIO_RWR_ALR50_VOL", devices.RWR_INTERFACE, 3874, 157, { 0, 1 }, ALR_45_50, "ALR-50 Volume")
F_14:defineToggleSwitch("RIO_RWR_ALR45_POWER", devices.RWR_INTERFACE, 3875, 174, ALR_45_50, "Power Switch")
F_14:defineSpringloaded_3PosTumb("RIO_RWR_ALR45_LOW_MID_BAND_TEST", devices.RWR_INTERFACE, 3876, 3876, 169, ALR_45_50, "LOW/MID Band Test Switch", { positions = { "LOW", "OFF", "MID" } })
F_14:defineToggleSwitch("RIO_RWR_ALR45_HIGH_BAND_TEST", devices.RWR_INTERFACE, 3877, 170, ALR_45_50, "HIGH Band Test Switch", { positions = { "OFF", "HIGH" } })
F_14:defineToggleSwitch("RIO_RWR_ALR45_ML_TEST", devices.RWR_INTERFACE, 3878, 171, ALR_45_50, "ML Test Switch", { positions = { "OFF", "ML" } })
F_14:defineToggleSwitch("RIO_RWR_ALR45_DISPLAY_TEST", devices.RWR_INTERFACE, 3879, 172, ALR_45_50, "DISPLAY Test Switch", { positions = { "OFF", "DISPLAY" } })

F_14:defineString("PLT_UHF_DISP", function(_)
	return get_radio_display(indicators.PLT_UHF)
end, 7, "UHF 1", "PILOT UHF ARC-159 Radio Display")

F_14:defineToggleSwitch("RIO_ICS_UHF_UPR_LWR", devices.ICS, 3611, 380, "ICS", "RIO V/UHF 2 ANT Switch", { positions = { "LWR", "UPR" } })

local PLT_NVG = "PLT NVG"

F_14:defineToggleSwitch("PLT_NVG_BIN", devices.COCKPITMECHANICS, 3970, 2150, PLT_NVG, "Storage Bin")
F_14:defineToggleSwitch("PLT_NVG", devices.COCKPITMECHANICS, 3971, 2152, PLT_NVG, "Equip NVGs")

local RIO_NVG = "RIO NVG"

F_14:defineToggleSwitch("RIO_NVG", devices.COCKPITMECHANICS, 3972, 2151, RIO_NVG, "Equip NVGs")

F_14:defineToggleSwitch("PLT_FLAPS_OUTBOARD", devices.FLAPS, 3997, 227, "Flaps", "Flaps Lever Outboard")

local WINDSHIELD_DEFOG = "Windshield Defog"

F_14:define3PosTumb("WINDSHIELD_DEFOG", devices.COCKPITMECHANICS, 3996, 975, WINDSHIELD_DEFOG, "Windshield Defog", { positions = { "MIN", "NORM", "MAX" } })

local RUDDER = "Rudder"

F_14:define3PosTumb("RUDDER_TRIM", devices.AVIONICSCORE, 3113, 8116, RUDDER, "Rudder Trim", { positions = { "L", "OFF", "R" } })

local AAI = "AAI"

local AAI_CODE_POSITIONS = { "0", "1", "2", "3", "4", "5", "6", "7" }

F_14:defineMultipositionSwitch("RIO_AAI_MODE", devices.IFF, 3887, 893, 6, 1 / 6, AAI, "Interrogator Mode", { positions = { "OFF", "1", "2", "3", "4/A", "4/B" } })
F_14:defineMultipositionSwitch("RIO_AAI_CODE_ONES", devices.IFF, 3888, 897, 8, 1 / 8, AAI, "Interrogator Code (Ones)", { positions = AAI_CODE_POSITIONS })
F_14:defineMultipositionSwitch("RIO_AAI_CODE_TENS", devices.IFF, 3889, 896, 8, 1 / 8, AAI, "Interrogator Code (Tens)", { positions = AAI_CODE_POSITIONS })
F_14:defineMultipositionSwitch("RIO_AAI_CODE_HUNDREDS", devices.IFF, 3890, 895, 8, 1 / 8, AAI, "Interrogator Code (Hundreds)", { positions = AAI_CODE_POSITIONS })
F_14:defineMultipositionSwitch("RIO_AAI_CODE_THOUSANDS", devices.IFF, 3891, 894, 8, 1 / 8, AAI, "Interrogator Code (Thousands)", { positions = AAI_CODE_POSITIONS })
F_14:define3PosTumb("RIO_AAI_CHALLENGE_TEST", devices.IFF, 3886, 891, AAI, "Interrogator Challenge Code/Test", { positions = { "CHAL CC", "OFF", "TEST" } })
F_14:defineToggleSwitch("RIO_AAI_M4_ALARM_OVERRIDE", devices.IFF, 3885, 892, AAI, "Interrogator M4 Alarm Override")

F_14:reserveIntValue(65535) -- fault rotate, 898
F_14:defineGatedIndicatorLight("RIO_AAI_FAULT_LIGHT", 899, 0.5, nil, AAI, "Fault Light", { color = Color.GREEN })
F_14:reserveIntValue(65535) -- chal rotate, 900
F_14:defineGatedIndicatorLight("RIO_AAI_CHAL_LIGHT", 901, 0.5, nil, AAI, "Challenge Light", { color = Color.GREEN })

F_14:defineString("RIO_AAI_CODE", function(dev0)
	local thousands = Module.drum_value(dev0, 894, false, 8)
	local hundreds = Module.drum_value(dev0, 895, false, 8)
	local tens = Module.drum_value(dev0, 896, false, 8)
	local ones = Module.drum_value(dev0, 897, false, 8)

	return thousands .. hundreds .. tens .. ones
end, 4, AAI, "Interrogator Code")

-- DFCS

local cmds_display = ""
local tis = {
	line1 = "",
	line2 = "",
}
local dfcs_fault = ""

-- this one indication has data for a few different areas
F_14:addExportHook(function(_)
	local ale47_indicator = Module.parse_indication(33)
	cmds_display = ale47_indicator and ale47_indicator[4] or ""
	tis.line1 = ale47_indicator and ale47_indicator[5] or ""
	tis.line2 = ale47_indicator and ale47_indicator[6] or ""
	dfcs_fault = ale47_indicator and ale47_indicator[7] or ""
end)

F_14:definePushButton("PLT_DFCS_FAULT_DEC", devices.AFCS, 3105, 2131, "SAS", "DFCS Fault Decrease")
F_14:definePushButton("PLT_DFCS_FAULT_INC", devices.AFCS, 3104, 2132, "SAS", "DFCS Fault Increase")

F_14:defineString("PLT_DFCS_FAULT_DISPLAY", function(_)
	return dfcs_fault
end, 4, "SAS", "Fault Display")

local TIS = "TIS"

F_14:definePushButton("RIO_TIS_RCU1", devices.TACTICAL_IMAGING_SET, 3938, 885, TIS, "RCU 1")
F_14:definePushButton("RIO_TIS_RCU2", devices.TACTICAL_IMAGING_SET, 3939, 886, TIS, "RCU 2")
F_14:definePushButton("RIO_TIS_RCU3", devices.TACTICAL_IMAGING_SET, 3940, 887, TIS, "RCU 3")
F_14:definePushButton("RIO_TIS_RCU4", devices.TACTICAL_IMAGING_SET, 3941, 888, TIS, "RCU 4")
F_14:definePushButton("RIO_TIS_RCU5", devices.TACTICAL_IMAGING_SET, 3942, 889, TIS, "RCU 5")
F_14:definePushButton("RIO_TIS_RCU6", devices.TACTICAL_IMAGING_SET, 3943, 890, TIS, "RCU 6")
F_14:defineString("RIO_TIS_LINE1", function(_)
	return tis.line1
end, 24, TIS, "Display Line 1")
F_14:defineString("RIO_TIS_LINE2", function(_)
	return tis.line2
end, 24, TIS, "Display Line 2")

local ALE_47 = "ALE-47"

F_14:definePushButton("RIO_ALE_47_INHIBIT_01", devices.COUNTERMEASURES, 3920, 872, ALE_47, "Inhibit 01")
F_14:definePushButton("RIO_ALE_47_INHIBIT_02", devices.COUNTERMEASURES, 3921, 873, ALE_47, "Inhibit 02")
F_14:definePushButton("RIO_ALE_47_INHIBIT_CHAFF", devices.COUNTERMEASURES, 3922, 874, ALE_47, "Inhibit Chaff")
F_14:definePushButton("RIO_ALE_47_INHIBIT_FLARE", devices.COUNTERMEASURES, 3923, 875, ALE_47, "Inhibit Flare")
F_14:definePushButton("RIO_ALE_47_INHIBIT_RWR", devices.COUNTERMEASURES, 3924, 876, ALE_47, "Inhibit RWR")
F_14:definePushButton("RIO_ALE_47_INHIBIT_MWS", devices.COUNTERMEASURES, 3925, 877, ALE_47, "Inhibit MWS")
F_14:definePushButton("RIO_ALE_47_INHIBIT_JMR", devices.COUNTERMEASURES, 3926, 878, ALE_47, "Inhibit JMR")
F_14:definePushButton("RIO_ALE_47_ENTER_BIT", devices.COUNTERMEASURES, 3927, 879, ALE_47, "Enter / BIT")

F_14:defineMultipositionSwitch("RIO_ALE_47_MODE", devices.COUNTERMEASURES, 3918, 880, 6, 0.2, ALE_47, "Mode", { positions = { "OFF", "STBY", "MAN", "SEMI", "AUTO", "BYP" } })
F_14:defineMultipositionSwitch("RIO_ALE_47_MANUAL", devices.COUNTERMEASURES, 3919, 881, 5, 0.25, ALE_47, "Manual", { positions = { "1", "2", "3", "4", "PRG" } })

F_14:defineToggleSwitch("RIO_ALE_47_JETTISON", devices.COUNTERMEASURES, 3928, 871, ALE_47, "Jettison")
F_14:defineToggleSwitch("RIO_ALE_47_JETTISON_COVER", devices.COUNTERMEASURES, 3929, 870, ALE_47, "Jettison Cover", { positions = CommonPositions.COVER })
F_14:defineToggleSwitch("RIO_ALE_47_GND_TEST", devices.COUNTERMEASURES, 3931, 884, ALE_47, "Ground Test")
F_14:defineToggleSwitch("RIO_ALE_47_GND_TEST_COVER", devices.COUNTERMEASURES, 3932, 883, ALE_47, "Ground Test Cover", { positions = CommonPositions.COVER })

F_14:definePotentiometer("RIO_ALE_47_BRIGHTNESS_KNOB", devices.COUNTERMEASURES, 3930, 882, { 0, 1 }, ALE_47, "Brightness Knob")

F_14:defineGatedIndicatorLight("RIO_ALE_47_INHIBIT_01_LIGHT", 965, 0.5, nil, ALE_47, "Inhibit 01 Light", { color = Color.GREEN })
F_14:defineGatedIndicatorLight("RIO_ALE_47_INHIBIT_02_LIGHT", 966, 0.5, nil, ALE_47, "Inhibit 02 Light", { color = Color.GREEN })
F_14:defineGatedIndicatorLight("RIO_ALE_47_INHIBIT_CHAFF_LIGHT", 967, 0.5, nil, ALE_47, "Inhibit Chaff Light", { color = Color.GREEN })
F_14:defineGatedIndicatorLight("RIO_ALE_47_INHIBIT_FLARE_LIGHT", 968, 0.5, nil, ALE_47, "Inhibit Flare Light", { color = Color.GREEN })
F_14:defineGatedIndicatorLight("RIO_ALE_47_INHIBIT_RWR_LIGHT", 969, 0.5, nil, ALE_47, "Inhibit RWR Light", { color = Color.GREEN })
F_14:defineGatedIndicatorLight("RIO_ALE_47_INHIBIT_MWS_LIGHT", 970, 0.5, nil, ALE_47, "Inhibit MWS Light", { color = Color.GREEN })
F_14:defineGatedIndicatorLight("RIO_ALE_47_INHIBIT_JMR_LIGHT", 971, 0.5, nil, ALE_47, "Inhibit JMR Light", { color = Color.GREEN })
F_14:defineGatedIndicatorLight("RIO_ALE_READY_LIGHT", 972, 0.5, nil, ALE_47, "READY Light", { color = Color.GREEN })
F_14:defineGatedIndicatorLight("RIO_ALE_GO_LIGHT", 973, 0.5, nil, ALE_47, "GO Light", { color = Color.GREEN })
F_14:defineGatedIndicatorLight("RIO_ALE_NO_LIGHT", 973, 0.9, nil, ALE_47, "NO Light", { color = Color.GREEN })

F_14:defineFloat("RIO_ALE_47_BRIGHTNESS", 974, { 0, 1 }, ALE_47, "CMDS Brightness")

F_14:defineString("RIO_ALE_47_DISPLAY", function(_)
	return cmds_display
end, 16, ALE_47, "ALE-47 Display")

local PTID = "PTID"

F_14:definePushButton("RIO_PTID_LSK_1", devices.TID, 3915, 775, PTID, "LSK 1 (PB20)")
F_14:definePushButton("RIO_PTID_LSK_2", devices.TID, 3914, 776, PTID, "LSK 2 (PB19)")
F_14:definePushButton("RIO_PTID_LSK_3", devices.TID, 3913, 777, PTID, "LSK 3 (PB18)")
F_14:definePushButton("RIO_PTID_LSK_4", devices.TID, 3912, 778, PTID, "LSK 4 (PB17)")
F_14:definePushButton("RIO_PTID_LSK_5", devices.TID, 3911, 779, PTID, "LSK 5 (PB16)")
F_14:definePushButton("RIO_PTID_LSK_6", devices.TID, 3910, 780, PTID, "LSK 6 (PB15)")
F_14:definePushButton("RIO_PTID_LSK_7", devices.TID, 3909, 781, PTID, "LSK 7 (PB14)")
F_14:definePushButton("RIO_PTID_RSK_1", devices.TID, 3896, 782, PTID, "RSK 1 (PB1)")
F_14:definePushButton("RIO_PTID_RSK_2", devices.TID, 3897, 783, PTID, "RSK 2 (PB2)")
F_14:definePushButton("RIO_PTID_RSK_3", devices.TID, 3898, 784, PTID, "RSK 3 (PB3)")
F_14:definePushButton("RIO_PTID_RSK_4", devices.TID, 3899, 785, PTID, "RSK 4 (PB4)")
F_14:definePushButton("RIO_PTID_RSK_5", devices.TID, 3900, 786, PTID, "RSK 5 (PB5)")
F_14:definePushButton("RIO_PTID_RSK_6", devices.TID, 3901, 787, PTID, "RSK 6 (PB6)")
F_14:definePushButton("RIO_PTID_RSK_7", devices.TID, 3902, 788, PTID, "RSK 7 (PB7)")
F_14:definePushButton("RIO_PTID_BSK_1", devices.TID, 3908, 789, PTID, "BSK 1 (PB13)")
F_14:definePushButton("RIO_PTID_BSK_2", devices.TID, 3907, 790, PTID, "BSK 2 (PB12)")
F_14:definePushButton("RIO_PTID_BSK_3", devices.TID, 3906, 791, PTID, "BSK 3 (PB11)")
F_14:definePushButton("RIO_PTID_BSK_4", devices.TID, 3905, 792, PTID, "BSK 4 (PB10)")
F_14:definePushButton("RIO_PTID_BSK_5", devices.TID, 3904, 793, PTID, "BSK 5 (PB9)")
F_14:definePushButton("RIO_PTID_BSK_6", devices.TID, 3903, 794, PTID, "BSK 6 (PB8)")

F_14:defineMultipositionSwitch("RIO_PTID_NAV_MODE", devices.INS, 3106, 769, 6, 0.2, PTID, "Navigation Mode", { positions = { "OFF", "GND", "CVA", "INS", "AHRS", "IMU" } })
F_14:defineMultipositionSwitch("RIO_PTID_POWER", devices.TID, 3895, 773, 4, 1 / 3, PTID, "Power", { positions = { "OFF", "NIGHT", "AUTO", "DAY" } })

F_14:definePotentiometer("RIO_PTID_RASTER_BRIGHTNESS", devices.TID, 3894, 770, { 0, 1 }, PTID, "Raster Brightness")
F_14:definePotentiometer("RIO_PTID_STROKE_BRIGHTNESS", devices.TID, 3124, 771, { 0, 1 }, PTID, "Stroke Brightness")
F_14:definePotentiometer("RIO_PTID_CONTRAST", devices.TID, 3125, 772, { 0, 1 }, PTID, "Contrast")

F_14:definePushButton("RIO_PTID_TCS", devices.TID, 3916, 682, PTID, "TCS Video")
F_14:defineGatedIndicatorLight("RIO_PTID_TCS_LIGHT", 683, 0.5, nil, PTID, "TCS Video Enabled", { color = Color.GREEN })
F_14:definePushButton("RIO_PTID_JAM_STROBE", devices.TID, 3115, 1118, PTID, "Jam Strobe")
F_14:defineGatedIndicatorLight("RIO_PTID_JAM_STROBE_LIGHT", 6131, 0.5, nil, PTID, "Jam Strobe Enabled", { color = Color.GREEN })
F_14:definePushButton("RIO_PTID_LAUNCH_ZONE", devices.TID, 3120, 2113, PTID, "Launch Zone")
F_14:defineGatedIndicatorLight("RIO_PTID_LAUNCH_ZONE_LIGHT", 6133, 0.5, nil, PTID, "Launch Zone Enabled", { color = Color.GREEN })

-- unclear if this should be a control, but there doesn't seem to be any way to control it
F_14:defineFloat("RIO_PTID_FAULT", 774, { 0, 1 }, PTID, "Fault Knob")

-- the base model has an ECMD panel with similar controls, similarly positioned
-- but mode is a 2-pos switch on the right, whereas here it's a 3-pos on the left
local ECMD = "ECMD (Upgrade)"

F_14:defineToggleSwitch("RIO_ECMD_LETHAL_RNG", devices.ECMD, 3249, 869, ECMD, "Display Lethal Rings")
F_14:define3PosTumb("RIO_ECMD_OVERRIDE", devices.ECMD, 3248, 867, ECMD, "Display Override", { positions = { "BIT", "OFF", "ECM" } })
F_14:define3PosTumb("RIO_ECMD_MODE", devices.ECMD, 3247, 866, ECMD, "Display Mode", { positions = { "TID", "NAV", "ECM" } })
F_14:define3PosTumb("RIO_ECMD_OPTION", devices.ECMD, 3250, 868, ECMD, "Display Option", { positions = { "NORM", "1", "2" } })

local CDNU = "CDNU"

F_14:definePotentiometer("RIO_CDNU_BRIGHTNESS", devices.CDNU, 3068, 806, { 0, 1 }, CDNU, "CDNU Brightness")
F_14:defineToggleSwitch("RIO_CDNU_POWER", devices.CDNU, 3069, 797, CDNU, "Power")

F_14:definePushButton("RIO_CDNU_KEY_F1", devices.CDNU, 3037, 807, CDNU, "F1")
F_14:definePushButton("RIO_CDNU_KEY_F2", devices.CDNU, 3038, 808, CDNU, "F2")
F_14:definePushButton("RIO_CDNU_KEY_F3", devices.CDNU, 3039, 809, CDNU, "F3")
F_14:definePushButton("RIO_CDNU_KEY_F4", devices.CDNU, 3040, 810, CDNU, "F4")
F_14:definePushButton("RIO_CDNU_KEY_F5", devices.CDNU, 3041, 811, CDNU, "F5")
F_14:definePushButton("RIO_CDNU_KEY_F6", devices.CDNU, 3042, 812, CDNU, "F6")
F_14:definePushButton("RIO_CDNU_KEY_F7", devices.CDNU, 3043, 813, CDNU, "F7")
F_14:definePushButton("RIO_CDNU_KEY_MENU", devices.CDNU, 3044, 814, CDNU, "MENU")
F_14:definePushButton("RIO_CDNU_LSK_1", devices.CDNU, 3060, 798, CDNU, "LSK 1")
F_14:definePushButton("RIO_CDNU_LSK_2", devices.CDNU, 3061, 799, CDNU, "LSK 2")
F_14:definePushButton("RIO_CDNU_LSK_3", devices.CDNU, 3062, 800, CDNU, "LSK 3")
F_14:definePushButton("RIO_CDNU_LSK_4", devices.CDNU, 3063, 801, CDNU, "LSK 4")
F_14:definePushButton("RIO_CDNU_RSK_1", devices.CDNU, 3064, 802, CDNU, "RSK 1")
F_14:definePushButton("RIO_CDNU_RSK_2", devices.CDNU, 3065, 803, CDNU, "RSK 2")
F_14:definePushButton("RIO_CDNU_RSK_3", devices.CDNU, 3066, 804, CDNU, "RSK 3")
F_14:definePushButton("RIO_CDNU_RSK_4", devices.CDNU, 3067, 805, CDNU, "RSK 4")
F_14:definePushButton("RIO_CDNU_ARROW_LEFT", devices.CDNU, 3047, 853, CDNU, "ARROW LEFT")
F_14:definePushButton("RIO_CDNU_ARROW_RIGHT", devices.CDNU, 3048, 854, CDNU, "ARROW RIGHT")
F_14:definePushButton("RIO_CDNU_ARROW_UP", devices.CDNU, 3045, 851, CDNU, "ARROW UP")
F_14:definePushButton("RIO_CDNU_ARROW_DOWN", devices.CDNU, 3046, 852, CDNU, "ARROW DOWN")
F_14:definePushButton("RIO_CDNU_SPEC_PERIOD", devices.CDNU, 3049, 855, CDNU, "PERIOD")
F_14:definePushButton("RIO_CDNU_SPEC_HYPHEN", devices.CDNU, 3050, 856, CDNU, "HYPHEN")
F_14:definePushButton("RIO_CDNU_SPEC_SLASH", devices.CDNU, 3051, 857, CDNU, "SLASH")
F_14:definePushButton("RIO_CDNU_FUNC_RNAV", devices.CDNU, 3052, 858, CDNU, "RNAV")
F_14:definePushButton("RIO_CDNU_FUNC_STAT", devices.CDNU, 3053, 859, CDNU, "STAT")
F_14:definePushButton("RIO_CDNU_SPEC_CLR", devices.CDNU, 3054, 860, CDNU, "CLR")
F_14:definePushButton("RIO_CDNU_FUNC_IDX", devices.CDNU, 3055, 861, CDNU, "IDX")
F_14:definePushButton("RIO_CDNU_FUNC_FPLN", devices.CDNU, 3056, 862, CDNU, "FPLAN")
F_14:definePushButton("RIO_CDNU_FUNC_PROG", devices.CDNU, 3057, 863, CDNU, "PROG")
F_14:definePushButton("RIO_CDNU_FUNC_DIR", devices.CDNU, 3058, 864, CDNU, "DIR")
F_14:definePushButton("RIO_CDNU_FUNC_MARK", devices.CDNU, 3059, 865, CDNU, "MARK")
F_14:definePushButton("RIO_CDNU_NUM_0", devices.CDNU, 3001, 815, CDNU, "0")
F_14:definePushButton("RIO_CDNU_NUM_1", devices.CDNU, 3002, 816, CDNU, "1")
F_14:definePushButton("RIO_CDNU_NUM_2", devices.CDNU, 3003, 817, CDNU, "2")
F_14:definePushButton("RIO_CDNU_NUM_3", devices.CDNU, 3004, 818, CDNU, "3")
F_14:definePushButton("RIO_CDNU_NUM_4", devices.CDNU, 3005, 819, CDNU, "4")
F_14:definePushButton("RIO_CDNU_NUM_5", devices.CDNU, 3006, 820, CDNU, "5")
F_14:definePushButton("RIO_CDNU_NUM_6", devices.CDNU, 3007, 821, CDNU, "6")
F_14:definePushButton("RIO_CDNU_NUM_7", devices.CDNU, 3008, 822, CDNU, "7")
F_14:definePushButton("RIO_CDNU_NUM_8", devices.CDNU, 3009, 823, CDNU, "8")
F_14:definePushButton("RIO_CDNU_NUM_9", devices.CDNU, 3010, 824, CDNU, "9")
F_14:definePushButton("RIO_CDNU_KEY_A", devices.CDNU, 3011, 825, CDNU, "A")
F_14:definePushButton("RIO_CDNU_KEY_B", devices.CDNU, 3012, 826, CDNU, "B")
F_14:definePushButton("RIO_CDNU_KEY_C", devices.CDNU, 3013, 827, CDNU, "C")
F_14:definePushButton("RIO_CDNU_KEY_D", devices.CDNU, 3014, 828, CDNU, "D")
F_14:definePushButton("RIO_CDNU_KEY_E", devices.CDNU, 3015, 829, CDNU, "E")
F_14:definePushButton("RIO_CDNU_KEY_F", devices.CDNU, 3016, 830, CDNU, "F")
F_14:definePushButton("RIO_CDNU_KEY_G", devices.CDNU, 3017, 831, CDNU, "G")
F_14:definePushButton("RIO_CDNU_KEY_H", devices.CDNU, 3018, 832, CDNU, "H")
F_14:definePushButton("RIO_CDNU_KEY_I", devices.CDNU, 3019, 833, CDNU, "I")
F_14:definePushButton("RIO_CDNU_KEY_J", devices.CDNU, 3020, 834, CDNU, "J")
F_14:definePushButton("RIO_CDNU_KEY_K", devices.CDNU, 3021, 835, CDNU, "K")
F_14:definePushButton("RIO_CDNU_KEY_L", devices.CDNU, 3022, 836, CDNU, "L")
F_14:definePushButton("RIO_CDNU_KEY_M", devices.CDNU, 3023, 837, CDNU, "M")
F_14:definePushButton("RIO_CDNU_KEY_N", devices.CDNU, 3024, 838, CDNU, "N")
F_14:definePushButton("RIO_CDNU_KEY_O", devices.CDNU, 3025, 839, CDNU, "O")
F_14:definePushButton("RIO_CDNU_KEY_P", devices.CDNU, 3026, 840, CDNU, "P")
F_14:definePushButton("RIO_CDNU_KEY_Q", devices.CDNU, 3027, 841, CDNU, "Q")
F_14:definePushButton("RIO_CDNU_KEY_R", devices.CDNU, 3028, 842, CDNU, "R")
F_14:definePushButton("RIO_CDNU_KEY_S", devices.CDNU, 3029, 843, CDNU, "S")
F_14:definePushButton("RIO_CDNU_KEY_T", devices.CDNU, 3030, 844, CDNU, "T")
F_14:definePushButton("RIO_CDNU_KEY_U", devices.CDNU, 3031, 845, CDNU, "U")
F_14:definePushButton("RIO_CDNU_KEY_V", devices.CDNU, 3032, 846, CDNU, "V")
F_14:definePushButton("RIO_CDNU_KEY_W", devices.CDNU, 3033, 847, CDNU, "W")
F_14:definePushButton("RIO_CDNU_KEY_X", devices.CDNU, 3034, 848, CDNU, "X")
F_14:definePushButton("RIO_CDNU_KEY_Y", devices.CDNU, 3035, 849, CDNU, "Y")
F_14:definePushButton("RIO_CDNU_KEY_Z", devices.CDNU, 3036, 850, CDNU, "Z")

local cdnu_replace_map = {
	[string.char(0x10)] = string.char(0xBB), -- → replaced with »
	[string.char(0x0F)] = string.char(0xAB), -- ← replaced with «
	[string.char(0x11)] = string.char(0xA9), -- ↔ replaced with ©
	[string.char(0x12)] = string.char(0xAE), -- ↕ replaced with ®
	[string.char(0x0E)] = string.char(0xB0), -- °
	[string.char(0x15)] = "{", -- ↑ replaced with {
	[string.char(0x16)] = "}", -- ↓ replaced with }
}

local function replace_cdnu_chars(line)
	if not line then
		return ""
	end

	local replacement = ""
	for i = 1, #line do
		local ch = line:sub(i, i)
		replacement = replacement .. (cdnu_replace_map[ch] or ch)
	end
	return replacement
end

local cdnu_lines = { "", "", "", "", "", "", "", "" }

F_14:addExportHook(function(_)
	local display = Module.parse_indication(28)

	for i = 1, 8 do
		cdnu_lines[i] = display and replace_cdnu_chars(display[i + 5]) or ""
	end
end)

local CDNU_LINE_LENGTH = 22

F_14:defineString("RIO_CDNU_LINE1", function(_)
	return cdnu_lines[1]
end, CDNU_LINE_LENGTH, CDNU, "Line 1")
F_14:defineString("RIO_CDNU_LINE2", function(_)
	return cdnu_lines[2]
end, CDNU_LINE_LENGTH, CDNU, "Line 2")
F_14:defineString("RIO_CDNU_LINE3", function(_)
	return cdnu_lines[3]
end, CDNU_LINE_LENGTH, CDNU, "Line 3")
F_14:defineString("RIO_CDNU_LINE4", function(_)
	return cdnu_lines[4]
end, CDNU_LINE_LENGTH, CDNU, "Line 4")
F_14:defineString("RIO_CDNU_LINE5", function(_)
	return cdnu_lines[5]
end, CDNU_LINE_LENGTH, CDNU, "Line 5")
F_14:defineString("RIO_CDNU_LINE6", function(_)
	return cdnu_lines[6]
end, CDNU_LINE_LENGTH, CDNU, "Line 6")
F_14:defineString("RIO_CDNU_LINE7", function(_)
	return cdnu_lines[7]
end, CDNU_LINE_LENGTH, CDNU, "Line 7")
F_14:defineString("RIO_CDNU_LINE8", function(_)
	return cdnu_lines[8]
end, CDNU_LINE_LENGTH, CDNU, "Line 8")

-- HUD CAGE Pushbutton (F-14B/U)
F_14:definePushButton("PLT_HUD_CAGE_BTN", devices.HUD, 3892, 759, "HUD", "PILOT HUD CAGE Button")
F_14:defineIndicatorLight("PLT_HUD_CAGE", 960, "PLT Indicator Lights", "PILOT HUD CAGE Light", { color = Color.GREEN })

return F_14
