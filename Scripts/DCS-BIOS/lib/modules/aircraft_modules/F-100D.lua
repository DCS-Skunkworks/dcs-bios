module("F100D", package.seeall)

local CommonPositions = require("Scripts.DCS-BIOS.lib.modules.CommonPositions")
local Module = require("Scripts.DCS-BIOS.lib.modules.Module")

--- @class F_100D: Module
local F_100D = Module:new("F-100D", 0xa800, { "F-100D" })

-- Special Args:
-- 22: Joystick visibility (Hidden > 0.5 )

local devices = {
	INSTRUMENTS = 1,
	ELECTRICAL = 2,
	TACAN = 3,
	UHF = 4,
	RADIO_COMPASS = 5,
	INTERCOM = 6,
	ADF = 7,
	COMM_AMPLIFIER = 8,
	HYDRAULICS = 9,
	ENGINE = 10,
	FUEL = 11,
	CANOPY = 12,
	AVIONICS = 13,
	J4_COMPASS = 14,
	WEAPONS = 15,
	WEAPONS2 = 16,
	DCU9A = 17,
	OXYGEN = 18,
	ECS = 19,
	FCS = 20,
	LIGHTING = 21,
	IFF = 22,
	SEEK_SILENCE = 23,
	STANDBY_COMPASS = 24,
	GUNSIGHT = 25,
	ABU11 = 26,
	DBM4C = 27,
	TYPEN9 = 28,
	KB3 = 29,
	AWRS = 30,
	PYLON_CONTROL = 31,
	TAILHOOK = 32,
	APG30 = 33,
	JET_COMPUTER = 34,
	ZLL = 35,
	RHAW = 36,
	BRAKES = 37,
	INSTRUMENT_SYSTEM = 38,
	LABS = 39,
	MACROS = 40,
	KNEEBOARD = 41,
	WEBVIEW = 42,
}

--- Computes the index location of a gauge
--- @param dev0 CockpitDevice dcs device 0
--- @param arg_number integer the dcs argument number
--- @param default_index integer the default index of the gauge
--- @return integer index the current gauge index
local function gauge_index(dev0, arg_number, default_index)
	local value = dev0:get_argument_value(arg_number)
	value = math.min(value, 0.6) -- nothing extends past 0.6

	return math.floor((value + 0.1 * default_index) * 10) % 7
end

-- Instrument Panel Top
-- AN/APR-25(V) RWR

-- Status Display Lights

-- Drag Chute Handle

local DRAG_CHUTE = "Drag Chute"

F_100D:define3PosTumb("DRAG_CHUTE", devices.BRAKES, 3001, 245, DRAG_CHUTE, "Drag Chute", { positions = { "STOW", "DEPLOY", "RELEASE" } })

-- Magnetic Compass

-- A-4 Gunsight / Wingspan / Radar Lock

-- Instrument Panel
-- Radio Remote Channel Indicator

-- AC Loadmeter

-- DC Loadmeter

-- Master Caution Light

-- Gun Selector

-- VGI ERECT Button

-- Fire / Overheat Warning Lights

-- Hydraulic Pressure Selector

-- Hydraulic Pressure Gauge

-- Standby Attitude Indicator

-- Airspeed/Mach Indicator

-- Attitude Indicator

local ATTITUDE = "Attitude Indicator"

F_100D:defineFloat("ATTITUDE_PITCH", 50, { -1, 1 }, ATTITUDE, "Pitch")
F_100D:defineFloat("ATTITUDE_ROLL", 51, { -1, 1 }, ATTITUDE, "Roll")
F_100D:defineFloat("ATTITUDE_OFF_FLAG", 55, { 1, 0 }, ATTITUDE, "Off Flag")

F_100D:definePotentiometer("ATTITUDE_ADJUST", devices.AVIONICS, 3002, 52, { 0, 1 }, ATTITUDE, "Attitude Indicator Adjust")

F_100D:defineIntegerFromGetter("ATTITUDE_POSITION", function(dev0)
	return gauge_index(dev0, 291, 0)
end, 6, ATTITUDE, "Attitude Indicator Position Index")

-- Vertical Velocity Indicator

local VVI = "Vertical Velocity Indicator"

F_100D:defineFloat("VVI_NEEDLE", 108, { -1, 1 }, VVI, "Vertical Velocity")

F_100D:defineIntegerFromGetter("VVI_POSITION", function(dev0)
	return gauge_index(dev0, 292, 1)
end, 6, VVI, "Vertical Velocity Indicator Position Index")

-- Turn-and-Slip Indicator

-- Accelerometer

-- Oil Pressure Gauge

-- Clock

-- Master Heading Indicator

local MASTER_HEADING = "Master Heading Indicator"

F_100D:definePotentiometer("MASTER_HEADING_CORRECTION", devices.J4_COMPASS, 3007, 42, { 0, 1 }, MASTER_HEADING, "Compass Correction")

F_100D:defineFloat("MASTER_HEADING_CARD", 40, { 0, 1 }, MASTER_HEADING, "Compass Card")
F_100D:defineFloat("MASTER_HEADING_NEEDLE", 41, { 0, 1 }, MASTER_HEADING, "Compass Needle")

F_100D:defineIntegerFromGetter("MASTER_HEADING_POSITION", function(dev0)
	return gauge_index(dev0, 293, 2)
end, 6, MASTER_HEADING, "Master Heading Indicator Position Index")

-- Radio Magnetic Indicator

local RADIO_HEADING = "Radio Magnetic Indicator"

F_100D:defineFloat("RADIO_HEADING_CARD", 165, { 0, 1 }, RADIO_HEADING, "Compass Card")
F_100D:defineFloat("RADIO_HEADING_NEEDLE", 166, { 0, 1 }, RADIO_HEADING, "Compass Needle")
F_100D:defineFloat("RADIO_HEADING_COURSE", 167, { 0, 1 }, RADIO_HEADING, "Compass Course")

F_100D:defineIntegerFromGetter("RADIO_HEADING_POSITION", function(dev0)
	return gauge_index(dev0, 294, 3)
end, 6, RADIO_HEADING, "Radio Magnetic Indicator Position Index")

-- Altimeter

local ALTIMETER = "Altimeter"

F_100D:defineRotary("ALTIMETER_ADJUST", devices.AVIONICS, 3007, 203, ALTIMETER, "Barometric Pressure Adjustment")
F_100D:define3PosTumb("ALTIMETER_MODE", devices.AVIONICS, 3014, 204, ALTIMETER, "Altimeter Mode", { positions = { "RESET", "NORM", "STBY" } })

F_100D:defineFloat("ALTIMETER_ALTITUDE_TEN_THOUSANDS", 196, { 0, 1 }, ALTIMETER, "Altitude Drum (Ten Thousands)")
F_100D:defineFloat("ALTIMETER_ALTITUDE_THOUSANDS", 197, { 0, 1 }, ALTIMETER, "Altitude Drum (Thousands)")
F_100D:defineFloat("ALTIMETER_ALTITUDE_HUNDREDS", 198, { 0, 1 }, ALTIMETER, "Altitude Drum (Hundreds)")

F_100D:defineFloat("ALTIMETER_PRESSURE_TENS", 199, { 0, 1 }, ALTIMETER, "Pressure Drum (Tens)")
F_100D:defineFloat("ALTIMETER_PRESSURE_ONES", 200, { 0, 1 }, ALTIMETER, "Pressure Drum (Ones)")
F_100D:defineFloat("ALTIMETER_PRESSURE_TENTHS", 201, { 0, 1 }, ALTIMETER, "Pressure Drum (Tenths)")
F_100D:defineFloat("ALTIMETER_PRESSURE_HUNDREDTHS", 202, { 0, 1 }, ALTIMETER, "Pressure Drum (Hundredths)")

F_100D:defineFloat("ALTIMETER_STANDBY_FLAG", 205, { 0, 1 }, ALTIMETER, "Standby Flag")

F_100D:defineFloat("ALTIMETER_NEEDLE", 195, { 0, 1 }, ALTIMETER, "Altimeter Needle")

local MAP_10K = { [0] = " ", [9] = "-" }

local function altimeter_10k_value(dev0, arg_number)
	local drum_value = Module.drum_value(dev0, arg_number)
	return MAP_10K[drum_value] or tostring(drum_value)
end

F_100D:defineString("ALTIMETER_ALTITUDE", function(dev0)
	return altimeter_10k_value(dev0, 196) .. Module.drum_set(dev0, 197, 198)
end, 3, ALTIMETER, "Altitude Drum Value")

F_100D:defineString("ALTIMETER_PRESSURE", function(dev0)
	return Module.drum_set(dev0, 199, 200, 201, 202)
end, 4, ALTIMETER, "Pressure Drum Value")

F_100D:defineIntegerFromGetter("ALTIMETER_POSITION", function(dev0)
	return gauge_index(dev0, 295, 4)
end, 6, ALTIMETER, "Altimeter Position Index")

-- LABS Dive-and-Roll Indicator

-- Exhaust Temperature Gauge

-- Tachometer

-- Sight Selector Unit

-- TACAN Range Indicator

local TACAN_RANGE = "TACAN Range Indicator"

F_100D:defineFloat("TACAN_RANGE_HUNDREDS", 160, { 0, 1 }, TACAN_RANGE, "Range Drum (Hundreds)")
F_100D:defineFloat("TACAN_RANGE_TENS", 161, { 0, 1 }, TACAN_RANGE, "Range Drum (Tens)")
F_100D:defineFloat("TACAN_RANGE_ONES", 162, { 0, 1 }, TACAN_RANGE, "Range Drum (Ones)")
F_100D:defineFloat("TACAN_RANGE_FLAG", 163, { 0, 1 }, TACAN_RANGE, "Standby Flag")

F_100D:defineString("TACAN_RANGE_VALUE", function(dev0)
	return Module.drum_set(dev0, 160, 161, 162)
end, 3, TACAN_RANGE, "TACAN Range Drum Value")

F_100D:defineIntegerFromGetter("TACAN_RANGE_POSITION", function(dev0)
	return gauge_index(dev0, 296, 5)
end, 6, TACAN_RANGE, "TACAN Range Indicator Position Index")

-- Course Indicator

local COURSE = "Course Indicator"

F_100D:defineRotary("COURSE_SET", devices.TACAN, 3010, 186, COURSE, "Course Set")

F_100D:defineFloat("COURSE_NEEDLE", 180, { 0, 1 }, COURSE, "Course Needle")
F_100D:defineFloat("COURSE_TRACK_NEEDLE", 181, { -1, 1 }, COURSE, "Course Track Needle")
F_100D:defineFloat("COURSE_GLIDE_SLOPE_NEEDLE", 182, { -1, 1 }, COURSE, "Glide Slope Needle")

F_100D:defineFloat("COURSE_HUNDREDS_TENS", 183, { 0, 1 }, COURSE, "Course Drum (Hundreds/Tens)")
F_100D:defineFloat("COURSE_ONES", 185, { 0, 1 }, COURSE, "Course Drum (Ones)")

F_100D:defineFloat("COURSE_FROM_TO", 187, { -1, 1 }, COURSE, "FROM/TO Drum")
F_100D:defineFloat("COURSE_TRACK_OFF", 188, { 1, 0 }, COURSE, "Course Track Off Flag")
F_100D:defineFloat("COURSE_GLIDE_SLOPE_OFF", 189, { 1, 0 }, COURSE, "Course Glide Slope Off Flag")

F_100D:defineString("COURSE_VALUE", function(dev0)
	return string.format("%02d", Module.drum_value(dev0, 183, false, 36)) .. Module.drum_value(dev0, 185)
end, 3, COURSE, "Course Drum Value")

F_100D:defineIntegerFromGetter("COURSE_POSITION", function(dev0)
	return gauge_index(dev0, 297, 6)
end, 6, COURSE, "Course Indicator Position Index")

-- Tacan ILS Light (Inoperative)

-- Fuel Boost Pump INOP Light

-- Fuel Quantity Gauges

-- Fuel Flow Indicator

-- Engine Pressure Ratio Gauge

-- External Load Emergency Jettison Handle

-- Special Store Unlock Handle

-- Landing Gear Emergency Lowering Handle

-- Center Pedestal
-- DCU 9/A In-Flight Control Tester Panel

local DCU9A = "DCU 9/A In-Flight Control Tester Panel"

F_100D:defineToggleSwitch("DCU9A_LOCK", devices.DCU9A, 3003, 131, DCU9A, "DCU 9/A - Lock Switch", { positions = { "OS", "SGA" } })
F_100D:defineMultipositionSwitch("DCU9A_MODE", devices.DCU9A, 3001, 130, 4, 0.1, DCU9A, "DCU 9/A - Mode Selector", { positions = { "OFF", "SAFE", "GND", "AIR" } })

F_100D:definePushButton("DCU9A_WARN_LIGHT_PRESS_TO_TEST", devices.DCU9A, 3008, 133, DCU9A, "DCU 9/A - Warning Light Press-To-Test")
F_100D:definePotentiometer("DCU9A_WARN_LIGHT_DIM", devices.DCU9A, 3009, 134, { 0, 1 }, DCU9A, "DCU 9/A - Warning Light Dimmer")
F_100D:defineFloat("DCU9A_WARN_LIGHT", 135, { 0, 1 }, DCU9A, "DCU 9/A - Warning Light (green)")

F_100D:definePotentiometer("DCU9A_DIMMER_KNOB", devices.DCU9A, 3005, 132, { 0, 1 }, DCU9A, "DCU 9/A - Dimmer")
F_100D:definePushButton("DCU9A_LAMP_TEST", devices.DCU9A, 3004, 136, DCU9A, "DCU 9/A - Lamp Test Switch")

-- Drop Tank Panel

local DROP_TANK_PANEL = "Drop Tank Panel"

F_100D:defineFloat("DROP_TANK_FUEL_R", 140, { 0, 1 }, DROP_TANK_PANEL, "Drop Tank - Content R")
F_100D:defineFloat("DROP_TANK_FUEL_L", 141, { 0, 1 }, DROP_TANK_PANEL, "Drop Tank - Content L")
F_100D:definePushButton("DROP_TANK_GAUGE_TEST", devices.FUEL, 3020, 142, DROP_TANK_PANEL, "Drop Tank - Fuel Gauge Press-To-Test")

-- TRP Timer

local TRP_TIMER = "TRP Timer"

F_100D:definePotentiometer("TRP_TIMER", devices.LABS, 3001, 146, { 0, 1 }, TRP_TIMER, "LABS Pullup Timer")

-- LADD Release Timer

local LADD_TIMER = "LADD Release Timer"

F_100D:definePotentiometer("LADD_TIMER", devices.LABS, 3004, 145, { 0, 1 }, LADD_TIMER, "LABS Release Timer")

-- Foot Warmer

local FOOT_WARMER = "Foot Warmer"

F_100D:defineToggleSwitchManualRange("FOOT_WARMER", devices.ECS, 3020, 290, { 1, 0 }, FOOT_WARMER, "Foot Warmer Handle")

-- Seat

local SEAT = "Seat"

F_100D:defineToggleSwitch("SEAT_EJECTION_PIN", devices.CANOPY, 3012, 543, SEAT, "Ejection Seat Safety Pin", { positions = { "IN", "OUT" } })
F_100D:defineToggleSwitch("SEAT_EJECTION_ARM_RIGHT", devices.CANOPY, 3014, 546, SEAT, "Ejection Seat - Arm Right Handle", { positions = { "SAFE", "ARM" } })
F_100D:defineToggleSwitch("SEAT_EJECTION_ARM_LEFT", devices.CANOPY, 3015, 547, SEAT, "Ejection Seat - Arm Left Handle", { positions = { "SAFE", "ARM" } })
F_100D:defineToggleSwitch("SEAT_EJECTION_PULL_RIGHT", devices.CANOPY, 3016, 545, SEAT, "Ejection Seat - Pull Right Handle To Eject", { positions = { "DOWN", "EJECT" } })
F_100D:defineToggleSwitch("SEAT_EJECTION_PULL_LEFT", devices.CANOPY, 3017, 545, SEAT, "Ejection Seat - Pull Left Handle To Eject", { positions = { "DOWN", "EJECT" } })

F_100D:defineSpringloaded_3PosTumb("SEAT_MOVE", devices.CANOPY, 3018, 3018, 805, SEAT, "Ejection Seat - Move", { positions = { "UP", "MIDDLE", "DOWN" } })
F_100D:defineToggleSwitch("SEAT_ARMREST_LEFT", devices.CANOPY, 3025, 807, SEAT, "Seat Armrest Left")
F_100D:defineToggleSwitch("SEAT_ARMREST_RIGHT", devices.CANOPY, 3027, 808, SEAT, "Seat Armrest Right")
F_100D:defineFloat("SEAT_HEIGHT", 806, { 0, 1 }, SEAT, "Seat Height")

-- Stick

local STICK = "Stick"

F_100D:defineFloat("STICK_PITCH", 1, { -1, 1 }, STICK, "Stick - Pitch")
F_100D:defineFloat("STICK_ROLL", 2, { -1, 1 }, STICK, "Stick - Roll")
F_100D:defineToggleSwitch("STICK_SHOW_HIDE", devices.CANOPY, 3021, 22, STICK, "Stick Show/Hide")

F_100D:defineSpringloaded_3PosTumb("STICK_TRIM_PITCH", devices.FCS, 3003, 3004, 3, STICK, "Trim - Pitch", { positions = { "DOWN", "MIDDLE", "UP" } })
F_100D:defineSpringloaded_3PosTumb("STICK_TRIM_ROLL", devices.FCS, 3006, 3007, 4, STICK, "Trim - Roll", { positions = { "LEFT", "MIDDLE", "RIGHT" } })

F_100D:defineToggleSwitch("STICK_BOMB_REL", devices.WEAPONS, 3014, 5, STICK, "Bomb Release (Pickle)")
F_100D:defineToggleSwitch("STICK_RADAR_REJECT", devices.GUNSIGHT, 3025, 7, STICK, "Radar Reject")
F_100D:defineToggleSwitch("STICK_NWS_TOGGLE", devices.HYDRAULICS, 3010, 8, STICK, "NWS Toggle")
F_100D:defineToggleSwitch("STICK_DAMPER_DISCONNECT", devices.FCS, 3001, 9, STICK, "Damper Emergency Disconnect")

F_100D:reserveIntValue(2)

-- Rudder Pedals

local RUDDER_PED = "Rudder Pedals"

F_100D:defineFloat("RUDDER_PEDALS", 10, { -1, 1 }, RUDDER_PED, "Rudder Pedals")

-- Left Side
-- Left Circuit Breaker Panel

local LEFT_CB_PANEL = "Left Circuit Breaker Panel"

F_100D:defineToggleSwitch("LEFT_CB_SPECIAL_STORES_RELAY_1", devices.ELECTRICAL, 3051, 700, LEFT_CB_PANEL, "CB Special Stores Relay No.1")
F_100D:defineToggleSwitch("LEFT_CB_SPECIAL_STORES_RELAY_2", devices.ELECTRICAL, 3052, 701, LEFT_CB_PANEL, "CB Special Stores Relay No.2")
F_100D:defineToggleSwitch("LEFT_CB_SPECIAL_STORES_RELAY_3", devices.ELECTRICAL, 3053, 702, LEFT_CB_PANEL, "CB Special Stores Relay No.3")
F_100D:defineToggleSwitch("LEFT_CB_SPL_STORE_PANEL", devices.ELECTRICAL, 3054, 703, LEFT_CB_PANEL, "CB Special Stores Panel")
F_100D:defineToggleSwitch("LEFT_CB_SPL_STORE_FIN_CONT", devices.ELECTRICAL, 3055, 704, LEFT_CB_PANEL, "CB Special Stores Fin Control")

-- Left Aft Circuit Breaker Panel

local LEFT_AFT_CB_PANEL = "Left Aft Circuit Breaker Panel"

F_100D:defineToggleSwitch("LEFT_CB_GUN_POWER", devices.ELECTRICAL, 3056, 710, LEFT_AFT_CB_PANEL, "CB Gun Camera")
F_100D:defineToggleSwitch("LEFT_CB_TER_POWER", devices.ELECTRICAL, 3057, 711, LEFT_AFT_CB_PANEL, "CB TER Power")
F_100D:defineToggleSwitch("LEFT_CB_EMPTY_CONTROL", devices.ELECTRICAL, 3058, 712, LEFT_AFT_CB_PANEL, "CB Empty Control")
F_100D:defineToggleSwitch("LEFT_CB_NOSE_ARM", devices.ELECTRICAL, 3059, 713, LEFT_AFT_CB_PANEL, "CB Nose Arm")
F_100D:defineToggleSwitch("LEFT_CB_TAIL_ARM", devices.ELECTRICAL, 3060, 714, LEFT_AFT_CB_PANEL, "CB Tail Arm")
F_100D:defineToggleSwitch("LEFT_CB_GUN_FIRE_MISSILES_CAMERA", devices.ELECTRICAL, 3061, 715, LEFT_AFT_CB_PANEL, "CB Gun Fire Missiles & Camera")

F_100D:defineToggleSwitch("LEFT_CB_GEAR_POS_IND", devices.ELECTRICAL, 3062, 716, LEFT_AFT_CB_PANEL, "CB LDG Gear Position Indicator & Fuel Shut-Off Light")
F_100D:defineToggleSwitch("LEFT_CB_GEAR_POS_CONTROL", devices.ELECTRICAL, 3063, 717, LEFT_AFT_CB_PANEL, "CB LDG Gear Positon Control")
F_100D:defineToggleSwitch("LEFT_CB_GEAR_UNSAFE_WARN", devices.ELECTRICAL, 3064, 718, LEFT_AFT_CB_PANEL, "CB LDG Gear Unsafe Warning")
F_100D:defineToggleSwitch("LEFT_CB_RAM_AIR_TURBINE", devices.ELECTRICAL, 3065, 719, LEFT_AFT_CB_PANEL, "CB Ram Air Turbine")
F_100D:defineToggleSwitch("LEFT_CB_FLAP_POS", devices.ELECTRICAL, 3066, 720, LEFT_AFT_CB_PANEL, "CB Flap Position")
F_100D:defineToggleSwitch("LEFT_CB_EMER_FLAP", devices.ELECTRICAL, 3067, 721, LEFT_AFT_CB_PANEL, "CB Emergency Flap")
F_100D:defineToggleSwitch("LEFT_CB_ANTI_SKID", devices.ELECTRICAL, 3068, 722, LEFT_AFT_CB_PANEL, "CB Anti-Skid Power")
F_100D:defineToggleSwitch("LEFT_CB_ARM_SAFE_GND_LOCKOUT", devices.ELECTRICAL, 3069, 723, LEFT_AFT_CB_PANEL, "CB Arm Safe Ground Lockout, LDG & TAXI Lights Position")

F_100D:defineToggleSwitch("LEFT_CB_IGNITION", devices.ELECTRICAL, 3070, 724, LEFT_AFT_CB_PANEL, "CB Ignition")
F_100D:defineToggleSwitch("LEFT_CB_FLIGHT_CTRL_HYD_PRESS", devices.ELECTRICAL, 3071, 725, LEFT_AFT_CB_PANEL, "CB Flight Control HYD Pressure Test & Fail Warning")
F_100D:defineToggleSwitch("LEFT_CB_WIDEBAND", devices.ELECTRICAL, 3072, 726, LEFT_AFT_CB_PANEL, "CB Wide Band")
F_100D:defineToggleSwitch("LEFT_CB_FUEL_SHUTOFF_STARTER_IGN_CTRL", devices.ELECTRICAL, 3073, 727, LEFT_AFT_CB_PANEL, "CB Fuel Shutoff, Starter & Ignition Control")
F_100D:defineToggleSwitch("LEFT_CB_LDG_TAXI", devices.ELECTRICAL, 3074, 728, LEFT_AFT_CB_PANEL, "CB LDG & TAXI Lights Control")
F_100D:defineToggleSwitch("LEFT_CB_DROP_TANK", devices.ELECTRICAL, 3075, 729, LEFT_AFT_CB_PANEL, "CB Drop Tank Fuel Control")

F_100D:defineToggleSwitch("LEFT_CB_INSTRUMENT_PANEL_VIBRATOR", devices.ELECTRICAL, 3076, 730, LEFT_AFT_CB_PANEL, "CB Instrument Panel Vibrator")
F_100D:defineToggleSwitch("LEFT_CB_FIRE_DET", devices.ELECTRICAL, 3077, 731, LEFT_AFT_CB_PANEL, "CB Fire Detection")
F_100D:defineToggleSwitch("LEFT_CB_TURN_SLIP_INDICATOR", devices.ELECTRICAL, 3078, 732, LEFT_AFT_CB_PANEL, "CB Turn & Slip Indicator")
F_100D:defineToggleSwitch("LEFT_CB_AUTO_PILOT", devices.ELECTRICAL, 3079, 733, LEFT_AFT_CB_PANEL, "CB Auto Pilot")
F_100D:defineToggleSwitch("LEFT_CB_SPL_STORES_LOCK_INDICATOR", devices.ELECTRICAL, 3080, 734, LEFT_AFT_CB_PANEL, "CB Special Stores Lock Indicator")

F_100D:defineToggleSwitch("LEFT_CB_TAKEOFF_RUDDER_TRIM", devices.ELECTRICAL, 3081, 735, LEFT_AFT_CB_PANEL, "CB Take Off & Rudder Trim")
F_100D:defineToggleSwitch("LEFT_CB_STAB_AIL_TRIM", devices.ELECTRICAL, 3082, 736, LEFT_AFT_CB_PANEL, "CB Stab & Aileron Trim")
F_100D:defineToggleSwitch("LEFT_CB_SPEED_BRK", devices.ELECTRICAL, 3083, 737, LEFT_AFT_CB_PANEL, "CB Speed Brake")
F_100D:defineToggleSwitch("LEFT_CB_PITCH_CORRECTION", devices.ELECTRICAL, 3084, 738, LEFT_AFT_CB_PANEL, "CB Pitch Correction")
F_100D:defineToggleSwitch("LEFT_CB_MISSILE_CTRL", devices.ELECTRICAL, 3085, 739, LEFT_AFT_CB_PANEL, "CB Missile Control")
F_100D:defineToggleSwitch("LEFT_CB_LDG_TAXI_POWER", devices.ELECTRICAL, 3086, 740, LEFT_AFT_CB_PANEL, "CB LDG & TAXI Lights Power")
F_100D:defineToggleSwitch("LEFT_CB_NOSE_GEAR_STEER", devices.ELECTRICAL, 3087, 741, LEFT_AFT_CB_PANEL, "CB Nose Gear Steering")

-- Speed Brake Emergency Dump Lever

-- Canopy Switch

-- LABS Y/R Gyro Check / Arresting Hook Panel

-- Pylon Loading Control Panel

local PYLON_LOAD_CTRL_PANEL = "Pylon Loading Control Panel"

F_100D:defineToggleSwitch("PYLON_LOAD_CTRL_LOCK", devices.WEAPONS, 3049, 410, PYLON_LOAD_CTRL_PANEL, "Pylon Load Control Lock", { positions = { "LOCKED", "UNLOCKED" } })
F_100D:defineToggleSwitch("PYLON_LOAD_CTRL_COVER", devices.WEAPONS, 3051, 411, PYLON_LOAD_CTRL_PANEL, "Pylon Load Control Cover", { positions = CommonPositions.COVER })

F_100D:defineMultipositionSwitch("PYLON_LOAD_CTRL_LH_IN", devices.WEAPONS, 3038, 414, 8, 0.1, PYLON_LOAD_CTRL_PANEL, "Pylon Test Loading Selector LH Wing INBD", { positions = { "1", "2", "3", "4", "5", "9", "7", "8" } })
F_100D:defineMultipositionSwitch("PYLON_LOAD_CTRL_LH_MID", devices.WEAPONS, 3037, 413, 8, 0.1, PYLON_LOAD_CTRL_PANEL, "Pylon Loading Selector LH Wing INTERM", { positions = { "1", "2", "3", "4", "5", "9", "9", "8" } })
F_100D:defineMultipositionSwitch("PYLON_LOAD_CTRL_LH_OUT", devices.WEAPONS, 3036, 412, 8, 0.1, PYLON_LOAD_CTRL_PANEL, "Pylon Loading Selector LH Wing OUTBD", { positions = { "1", "2", "3", "4", "5", "9", "9", "8" } })
F_100D:defineMultipositionSwitch("PYLON_LOAD_CTRL_RH_IN", devices.WEAPONS, 3039, 415, 8, 0.1, PYLON_LOAD_CTRL_PANEL, "Pylon Loading Selector RH Wing INBD", { positions = { "1", "2", "3", "4", "5", "9", "7", "8" } })
F_100D:defineMultipositionSwitch("PYLON_LOAD_CTRL_RH_MID", devices.WEAPONS, 3040, 416, 8, 0.1, PYLON_LOAD_CTRL_PANEL, "Pylon Loading Selector RH Wing INTERM", { positions = { "1", "2", "3", "4", "5", "9", "9", "8" } })
F_100D:defineMultipositionSwitch("PYLON_LOAD_CTRL_RH_OUT", devices.WEAPONS, 3041, 417, 8, 0.1, PYLON_LOAD_CTRL_PANEL, "Pylon Loading Selector RH Wing OUTBD", { positions = { "1", "2", "3", "4", "5", "9", "9", "8" } })

-- Missile Control Panel

local MISSILE_CONTROL = "Missile Control Panel"

F_100D:definePotentiometer("MISSILE_CONTROL_VOLUME", devices.WEAPONS, 3054, 400, { 0, 1 }, MISSILE_CONTROL, "Ready Signal Volume Control")
F_100D:definePushButton("MISSILE_CONTROL_SAFE_LAUNCH", devices.WEAPONS, 3057, 401, MISSILE_CONTROL, "Safe Launch Button")
F_100D:definePushButton("MISSILE_CONTROL_BYPASS", devices.WEAPONS, 3058, 402, MISSILE_CONTROL, "Station Bypass Switch", { positions = { "OFF", "NEXT MISSILE" } })
F_100D:defineMultipositionSwitch("MISSILE_CONTROL_MASTER", devices.WEAPONS, 3052, 403, 3, 0.1, MISSILE_CONTROL, "Missile Master Selector", { positions = { "RESET", "STBY", "READY" } })

-- Anti G Suit Pressure Regulating Valve

local ANTI_G_SUIT_TEST = "Anti G Suit Pressure Regulating Valve"

F_100D:definePushButton("ANTI_G_SUIT_TEST", devices.ECS, 3022, 250, ANTI_G_SUIT_TEST, "Anti G Suit Test")

-- Ground Fire Switch

local GROUND_FIRE = "Ground Fire Switch"

F_100D:defineToggleSwitch("GROUND_FIRE_PIN", devices.WEAPONS, 3018, 406, GROUND_FIRE, "Ground Fire Safety Pin", { positions = { "IN", "OUT" } })
F_100D:definePushButton("GROUND_FIRE_SWITCH", devices.WEAPONS, 3020, 407, GROUND_FIRE, "Ground Fire Switch", { positions = { "SAFE", "ON" } })

-- Camera Control Panel

local CAMERA_PANEL = "Camera Control Panel"

F_100D:defineMultipositionSwitch("CAMERA_PANEL_SELECTOR", devices.KB3, 3001, 395, 4, 0.1, CAMERA_PANEL, "Camera Selector Knob", { positions = { "OFF", "GUN", "STRIKE", "BOTH" } })
F_100D:definePotentiometer("CAMERA_PANEL_DELAY", devices.KB3, 3003, 396, { 0, 1 }, CAMERA_PANEL, "Camera Timer - Start Delay")
F_100D:definePotentiometer("CAMERA_PANEL_PRESET", devices.KB3, 3005, 397, { 0, 1 }, CAMERA_PANEL, "Camera Timer - Preset Run Time")

-- Spare Lamps Panel

-- Armament Control Panel

-- External Load Auxiliary Release Panel

local AUX_RELEASE = "External Load Auxiliary Release Panel"

F_100D:definePushButton("AUX_RELEASE_OUTBD", devices.WEAPONS, 3062, 371, AUX_RELEASE, "Aux Release - Outboard")
F_100D:definePushButton("AUX_RELEASE_INT_MED", devices.WEAPONS, 3063, 372, AUX_RELEASE, "Aux Release - Intermediate")
F_100D:definePushButton("AUX_RELEASE_INBD", devices.WEAPONS, 3064, 373, AUX_RELEASE, "Aux Release - Inboard")

F_100D:defineToggleSwitch("AUX_RELEASE_SIGHT_FILAMENT", devices.GUNSIGHT, 3017, 370, AUX_RELEASE, "Gun Sight Filament", { positions = { "PRIM", "SEC" } })
F_100D:definePotentiometer("AUX_RELEASE_RANGE_SWEEP", devices.WEAPONS, 3059, 374, { 0, 1 }, AUX_RELEASE, "Radar Range Sweep")
F_100D:definePotentiometer("AUX_RELEASE_SIGHT_DIMMER", devices.GUNSIGHT, 3014, 375, { 0, 1 }, AUX_RELEASE, "Gun Sight Dimmer")

-- Command Radio Control Panel

-- Seek Silence Control Panel

-- AWRS Control Panel

-- Throttle

-- Flaps Handle

local FLAPS_HANDLE = "Flaps Handle"

F_100D:define3PosTumb("FLAPS_HANDLE", devices.HYDRAULICS, 3001, 254, FLAPS_HANDLE, "Flaps Handle", { positions = { "DOWN", "INTERMEDIATE", "UP" } })

-- Flaps Emergency Switch

local EMERGENCY_FLAPS = "Flaps Emergency Switch"

F_100D:defineToggleSwitch("EMERGENCY_FLAPS_COVER", devices.HYDRAULICS, 3013, 256, EMERGENCY_FLAPS, "Emergency Flaps Cover", { positions = CommonPositions.COVER })
F_100D:defineToggleSwitch("EMERGENCY_FLAPS_SWITCH", devices.HYDRAULICS, 3015, 257, EMERGENCY_FLAPS, "Emergency Flaps Switch", { positions = { "NORMAL", "EMERGENCY DOWN" } })

-- Engine and Flight Control Panel

-- Landing Gear Control Panel

-- Right Side
-- Indicator and Caution Light Panel

local INDICATOR_PANEL = "Indicator and Caution Light Panel"

F_100D:definePushButton("IFF_CAUTION_LIGHT_PRESS", devices.IFF, 3012, 580, INDICATOR_PANEL, "IFF Caution Light Press-To-Test")
F_100D:definePotentiometer("IFF_CAUTION_LIGHT_DIM", devices.IFF, 3013, 581, { 0, 1 }, INDICATOR_PANEL, "IFF Caution Light Dimmer")
F_100D:defineFloat("IFF_CAUTION_LIGHT", 582, { 0, 1 }, INDICATOR_PANEL, "IFF Caution Indicator Light (yellow)")

F_100D:definePushButton("INDICATOR_GUIDE_VANE_BUTTON", devices.LIGHTING, 3029, 650, INDICATOR_PANEL, "Guide Vane Anti-Ice On Warning Button")
F_100D:definePushButton("INDICATOR_ANTI_SKID_BUTTON", devices.LIGHTING, 3030, 651, INDICATOR_PANEL, "Anti Skid Off Warning Button")
F_100D:definePushButton("INDICATOR_HEAT_VENT_BUTTON", devices.LIGHTING, 3031, 652, INDICATOR_PANEL, "Heat Vent Overheated Warning Button")
F_100D:definePushButton("INDICATOR_ENG_OIL_OVERHEAT_BUTTON", devices.LIGHTING, 3032, 653, INDICATOR_PANEL, "Engine Oil Overheated Warning Button")
F_100D:definePushButton("INDICATOR_EMER_FUEL_REG_BUTTON", devices.LIGHTING, 3033, 654, INDICATOR_PANEL, "Emer Fuel Reg On Warning Button")
F_100D:definePushButton("INDICATOR_FLIGHT_SYS_FAIL_BUTTON", devices.LIGHTING, 3034, 655, INDICATOR_PANEL, "Flight Sys Fail Warning Button")
F_100D:definePushButton("INDICATOR_INST_POWER_BUTTON", devices.LIGHTING, 3035, 656, INDICATOR_PANEL, "Inst A.C. Power Off Warning Button")
F_100D:definePushButton("INDICATOR_AC_GEN_BUTTON", devices.LIGHTING, 3036, 657, INDICATOR_PANEL, "AC Generator Off Warning Button")
F_100D:definePushButton("INDICATOR_DC_GEN_BUTTON", devices.LIGHTING, 3037, 658, INDICATOR_PANEL, "DC Generator Off Warning Button")
F_100D:definePushButton("INDICATOR_EQUIP_AIR_OVERHEAT_BUTTON", devices.LIGHTING, 3038, 659, INDICATOR_PANEL, "Equip Air Overheat Warning Button")
F_100D:definePushButton("INDICATOR_DROP_TANK_BUTTON", devices.LIGHTING, 3039, 660, INDICATOR_PANEL, "Sel. Drop Tank Empty Warning Button")
F_100D:definePushButton("INDICATOR_AAR_READY_BUTTON", devices.LIGHTING, 3040, 661, INDICATOR_PANEL, "Air Refueling Ready Warning Button")

F_100D:defineFloat("INDICATOR_GUIDE_VANE_LIGHT", 620, { 0, 1 }, INDICATOR_PANEL, "Guide Vane Anti-Ice On Warning Light (yellow)")
F_100D:defineFloat("INDICATOR_ANTI_SKID_LIGHT", 621, { 0, 1 }, INDICATOR_PANEL, "Anti Skid Off Warning Light (yellow)")
F_100D:defineFloat("INDICATOR_HEAT_VENT_LIGHT", 622, { 0, 1 }, INDICATOR_PANEL, "Heat Vent Overheated Warning Light (yellow)")
F_100D:defineFloat("INDICATOR_ENG_OIL_OVERHEAT_LIGHT", 623, { 0, 1 }, INDICATOR_PANEL, "Engine Oil Overheated Warning Light (yellow)")
F_100D:defineFloat("INDICATOR_EMER_FUEL_REG_LIGHT", 624, { 0, 1 }, INDICATOR_PANEL, "Emer Fuel Reg On Warning Light (yellow)")
F_100D:defineFloat("INDICATOR_FLIGHT_SYS_FAIL_LIGHT", 625, { 0, 1 }, INDICATOR_PANEL, "Flight Sys Fail Warning Light (yellow)")
F_100D:defineFloat("INDICATOR_INST_POWER_LIGHT", 626, { 0, 1 }, INDICATOR_PANEL, "Inst A.C. Power Off Warning Light (yellow)")
F_100D:defineFloat("INDICATOR_AC_GEN_LIGHT", 627, { 0, 1 }, INDICATOR_PANEL, "AC Generator Off Warning Light (yellow)")
F_100D:defineFloat("INDICATOR_DC_GEN_LIGHT", 628, { 0, 1 }, INDICATOR_PANEL, "DC Generator Off Warning Light (yellow)")
F_100D:defineFloat("INDICATOR_EQUIP_AIR_OVERHEAT_LIGHT", 629, { 0, 1 }, INDICATOR_PANEL, "Equip Air Overheat Warning Light (yellow)")
F_100D:defineFloat("INDICATOR_DROP_TANK_LIGHT", 631, { 0, 1 }, INDICATOR_PANEL, "Sel. Drop Tank Empty Warning Light (green)")
F_100D:defineFloat("INDICATOR_AAR_READY_LIGHT", 632, { 0, 1 }, INDICATOR_PANEL, "Air Refueling Ready Warning Light (green)")

-- Electrical Control Panel

local ELEC_PANEL = "Electrical Control Panel"

F_100D:defineToggleSwitch("ELEC_BATTERY", devices.ELECTRICAL, 3001, 570, ELEC_PANEL, "Battery Main Switch")
F_100D:defineToggleSwitch("ELEC_AC_GEN_COVER", devices.ELECTRICAL, 3007, 571, ELEC_PANEL, "AC Generator Cover", { positions = CommonPositions.COVER })
F_100D:defineSpringloaded_3PosTumb("ELEC_AC_GEN", devices.ELECTRICAL, 3009, 3009, 572, ELEC_PANEL, "AC Generator Switch", { positions = { "OFF", "ON", "RESET" } })
F_100D:defineToggleSwitch("ELEC_DC_GEN_COVER", devices.ELECTRICAL, 3003, 576, ELEC_PANEL, "DC Generator Cover", { positions = CommonPositions.COVER })
F_100D:defineSpringloaded_3PosTumb("ELEC_DC_GEN", devices.ELECTRICAL, 3005, 3005, 577, ELEC_PANEL, "DC Generator Switch", { positions = { "ON", "OFF", "RESET" } })

F_100D:definePushButton("ELEC_STARTER_ENG_IGNITION_START_BUTTON", devices.ENGINE, 3010, 574, ELEC_PANEL, "Starter Engine Ignition - START Button")
F_100D:definePushButton("ELEC_STARTER_ENG_IGNITION_STOP_BUTTON", devices.ENGINE, 3009, 573, ELEC_PANEL, "Starter Engine Ignition - STOP Button")
F_100D:defineFloat("ELEC_STARTER_ENG_IGNITION_LIGHT", 575, { 0, 1 }, ELEC_PANEL, "Starter Engine Ignition - Light (red)")

-- Oxygen Regulator Control Panel

local OXYGEN_PANEL = "Oxygen Regulator Control Panel"

F_100D:defineFloat("OXYGEN_FLOW", 561, { 0, 1 }, OXYGEN_PANEL, "Oxygen Flow Indicator")
F_100D:defineFloat("OXYGEN_PRESSURE", 560, { 0, 1 }, OXYGEN_PANEL, "Oxygen Pessure Gauge")
F_100D:defineSpringloaded_3PosTumb("OXYGEN_TEST", devices.OXYGEN, 3005, 3005, 562, OXYGEN_PANEL, "Oxygen Emergency/Test", { positions = { "TEST MASK", "NORMAL", "EMERGENCY" } })
F_100D:defineToggleSwitch("OXYGEN_DILUTER", devices.OXYGEN, 3003, 563, OXYGEN_PANEL, "Oxygen Diluter", { positions = { "NORMAL", "100%" } })
F_100D:defineToggleSwitch("OXYGEN_SUPPLY", devices.OXYGEN, 3001, 564, OXYGEN_PANEL, "Oxygen Supply")

-- Liquid Oxygen Gauge

local OXY_LITERS_GAUGE = "Liquid Oxygen Gauge"

F_100D:defineFloat("OXY_LITERS", 425, { 0, 1 }, OXY_LITERS_GAUGE, "Liquid Oxygen Gauge")

-- Canopy Internal Manual Emergency Release Handle

local CANOPY_MANUAL_RELEASE = "Canopy Internal Manual Emergency Release Handle"

F_100D:definePushButton("CANOPY_MANUAL_RELEASE_OPEN_HANDLE", devices.CANOPY, 3008, 459, CANOPY_MANUAL_RELEASE, "Open Canopy Release Handle")
F_100D:definePushButton("CANOPY_MANUAL_RELEASE_CLOSE_HANDLE", devices.CANOPY, 3009, 455, CANOPY_MANUAL_RELEASE, "Close Canopy Release Handle")
F_100D:definePushButton("CANOPY_MANUAL_RELEASE_SLIDE_CANOPY", devices.CANOPY, 3010, 456, CANOPY_MANUAL_RELEASE, "Slide Canopy Open")
F_100D:definePushButton("CANOPY_MANUAL_RELEASE_LIFT_CANOPY", devices.CANOPY, 3011, 457, CANOPY_MANUAL_RELEASE, "Lift Canopy Up")

-- Canopy Alternate Emergency Jettison Handle

local CANOPY_ALT_JETT = "Canopy Alternate Emergency Jettison Handle"

F_100D:defineToggleSwitch("CANOPY_JETT_PIN", devices.CANOPY, 3003, 542, CANOPY_ALT_JETT, "Canopy Jettison Handle Pin")
F_100D:defineToggleSwitch("CANOPY_JETT_LOCK", devices.CANOPY, 3005, 541, CANOPY_ALT_JETT, "Canopy Jettison Handle Lock")
F_100D:definePushButton("CANOPY_JETT_HANDLE", devices.CANOPY, 3007, 540, CANOPY_ALT_JETT, "Canopy Jettison Handle")

-- IFF/SIF Control Panel

local IFF_PANEL = "IFF/SIF Control Panel"

F_100D:defineMultipositionSwitch("IFF_CODE", devices.IFF, 3001, 512, 4, 0.1, IFF_PANEL, "IFF Code Selector", { positions = { "HOLD", "A", "B", "ZERO" } })
F_100D:definePushButton("IFF_CODE_LIFT", devices.IFF, 3002, 510, IFF_PANEL, "IFF Code Selector Lift")
F_100D:defineMultipositionSwitch("IFF_MASTER", devices.IFF, 3016, 519, 5, 0.1, IFF_PANEL, "IFF Master", { positions = { "OFF", "STBY", "LOW", "NORM", "EMER" } })
F_100D:definePushButton("IFF_MASTER_LIFT", devices.IFF, 3017, 511, IFF_PANEL, "IFF Master Lift")

F_100D:definePushButton("IFF_REPLY_LIGHT_PRESS", devices.IFF, 3004, 513, IFF_PANEL, "IFF Reply Light Press-To-Test")
F_100D:definePotentiometer("IFF_REPLY_LIGHT_DIM", devices.IFF, 3005, 514, { 0, 1 }, IFF_PANEL, "IFF Reply Light Dimmer")
F_100D:defineFloat("IFF_REPLY_LIGHT", 515, { 0, 1 }, IFF_PANEL, "IFF Reply Light (green)")
F_100D:definePushButton("IFF_TEST_LIGHT_PRESS", devices.IFF, 3008, 516, IFF_PANEL, "IFF Test Light Press-To-Test")
F_100D:definePotentiometer("IFF_TEST_LIGHT_DIM", devices.IFF, 3009, 517, { 0, 1 }, IFF_PANEL, "IFF Test Light Dimmer")
F_100D:defineFloat("IFF_TEST_LIGHT", 518, { 0, 1 }, IFF_PANEL, "IFF Test Light (green)")

F_100D:define3PosTumb("IFF_AUDIO", devices.IFF, 3019, 520, IFF_PANEL, "IFF Audio", { positions = { "LIGHT", "OUT", "AUDIO" } })
F_100D:define3PosTumb("IFF_M1", devices.IFF, 3020, 521, IFF_PANEL, "IFF M1", { positions = { "OUT", "ON", "TEST" } })
F_100D:define3PosTumb("IFF_M2", devices.IFF, 3021, 522, IFF_PANEL, "IFF M2", { positions = { "OUT", "ON", "TEST" } })
F_100D:define3PosTumb("IFF_M3", devices.IFF, 3022, 523, IFF_PANEL, "IFF M3", { positions = { "OUT", "ON", "TEST" } })
F_100D:define3PosTumb("IFF_MC", devices.IFF, 3023, 524, IFF_PANEL, "IFF MC", { positions = { "OUT", "ON", "TEST" } })
F_100D:define3PosTumb("IFF_RAD", devices.IFF, 3024, 525, IFF_PANEL, "IFF Radio", { positions = { "MON", "OUT", "TEST" } })

F_100D:defineToggleSwitch("IFF_MODE_4", devices.IFF, 3025, 526, IFF_PANEL, "IFF Mode 4", { positions = { "OUT", "ON" } })
F_100D:defineTumb("IFF_CODE_1", devices.IFF, 3026, 527, -1 / 8, { 7 / 8, 0 }, nil, false, IFF_PANEL, "IFF Code Wheel 1")
F_100D:defineTumb("IFF_CODE_2", devices.IFF, 3028, 528, -1 / 8, { 3 / 8, 0 }, nil, false, IFF_PANEL, "IFF Code Wheel 2")
F_100D:defineTumb("IFF_CODE_3", devices.IFF, 3030, 529, -1 / 8, { 7 / 8, 0 }, nil, false, IFF_PANEL, "IFF Code Wheel 3")
F_100D:defineTumb("IFF_CODE_4", devices.IFF, 3032, 530, -1 / 8, { 7 / 8, 0 }, nil, false, IFF_PANEL, "IFF Code Wheel 4")
F_100D:defineTumb("IFF_CODE_5", devices.IFF, 3034, 531, -1 / 8, { 7 / 8, 0 }, nil, false, IFF_PANEL, "IFF Code Wheel 5")
F_100D:defineTumb("IFF_CODE_6", devices.IFF, 3036, 532, -1 / 8, { 7 / 8, 0 }, nil, false, IFF_PANEL, "IFF Code Wheel 6")
F_100D:define3PosTumb("IFF_IDENT", devices.IFF, 3038, 533, IFF_PANEL, "IFF Ident", { positions = { "MIC", "OUT", "IDENT" } })

-- Radio Compass Control Panel

local ADF_PANEL = "Radio Compass Control Panel"

F_100D:defineSpringloaded_3PosTumb("ADF_LOOP", devices.RADIO_COMPASS, 3009, 3009, 550, ADF_PANEL, "ADF Loop L-R", { positions = { "LEFT", "CENTER", "RIGHT" } })
F_100D:defineMultipositionSwitch("ADF_BAND", devices.RADIO_COMPASS, 3003, 551, 4, 0.1, ADF_PANEL, "ADF Band Maid", { positions = { "200-100", "410-200", "850-410", "1750-850" } })
F_100D:defineToggleSwitch("ADF_CW_VOICE", devices.RADIO_COMPASS, 3010, 552, ADF_PANEL, "ADF Voice/CW", { positions = { "VOICE", "CW" } })
F_100D:defineMultipositionSwitch("ADF_MODE", devices.RADIO_COMPASS, 3001, 553, 5, 0.1, ADF_PANEL, "ADF Mode Dial", { positions = { "OFF", "COMP", "ANT", "LOOP", "CONT" } })
F_100D:defineRotary("ADF_TUNE", devices.RADIO_COMPASS, 3005, 554, ADF_PANEL, "ADF Tune")
F_100D:definePotentiometer("ADF_VOL", devices.RADIO_COMPASS, 3012, 555, { 0, 1 }, ADF_PANEL, "ADF Volume")
F_100D:defineFloat("ADF_FREQ_CARD", 556, { 0, 1 }, ADF_PANEL, "ADF Frequency Card")

-- TACAN Control Panel

local TACAN = "TACAN Control Panel"

F_100D:defineMultipositionSwitch("TACAN_MODE", devices.TACAN, 3001, 535, 4, 0.1, TACAN, "TACAN Function", { positions = { "OFF", "REC", "T/R", "A/A" } })
F_100D:definePotentiometer("TACAN_VOL", devices.TACAN, 3003, 536, { 0, 1 }, TACAN, "TACAN Volume Control")
F_100D:defineMultipositionSwitch("TACAN_ONES", devices.TACAN, 3006, 537, 10, 0.1, TACAN, "TACAN Channel Selector Ones")
F_100D:defineMultipositionSwitch("TACAN_TENS", devices.TACAN, 3008, 538, 13, 0.05, TACAN, "TACAN Channel Selector Tens")

-- J-4 Compass Control Panel

local J4_COMP = "J-4 Compass Control Panel"

F_100D:definePotentiometer("J4_LAT", devices.J4_COMPASS, 3001, 503, { 0, 1 }, J4_COMP, "J-4 Latitude")
F_100D:defineToggleSwitch("J4_HEADING_MODE", devices.J4_COMPASS, 3004, 504, J4_COMP, "J-4 Heading Mode", { positions = { "MAG", "DG" } })
F_100D:defineSpringloaded_3PosTumb("J4_SYNC", devices.J4_COMPASS, 3006, 3006, 505, J4_COMP, "J-4 Sync", { positions = { "DECR", "SET", "INCR" } })

-- Exterior Floodlight / Anticollision Light Panel

local EXT_FLOOD_BEACON = "Exterior Floodlight / Anticollision Light Panel"

F_100D:define3PosTumb("EFL_FLOODLIGHT", devices.LIGHTING, 3027, 490, EXT_FLOOD_BEACON, "Floodlight", { positions = { "DIM", "OFF", "BRIGHT" } })
F_100D:defineToggleSwitch("EFL_BEACON", devices.LIGHTING, 3025, 491, EXT_FLOOD_BEACON, "Anticollision Light")

-- Lighting Control Panel

local LIGHT_CONTROL_PANEL = "Lighting Control Panel"

F_100D:definePotentiometer("LCP_THUNDERSTORM_LIGHTS", devices.LIGHTING, 3001, 440, { 0, 1 }, LIGHT_CONTROL_PANEL, "Thunderstorm Lights")
F_100D:definePotentiometer("LCP_INST_FLOOD", devices.LIGHTING, 3007, 441, { 0, 1 }, LIGHT_CONTROL_PANEL, "Instrument Flood Lighting")
F_100D:definePotentiometer("LCP_INST_INDIRECT", devices.LIGHTING, 3004, 442, { 0, 1 }, LIGHT_CONTROL_PANEL, "Instrument Indirect Lighting")
F_100D:definePotentiometer("LCP_CONSOLE_FLOOD", devices.LIGHTING, 3013, 443, { 0, 1 }, LIGHT_CONTROL_PANEL, "Console Flood Lighting")
F_100D:definePotentiometer("LCP_CONSOLE_INDIRECT", devices.LIGHTING, 3010, 444, { 0, 1 }, LIGHT_CONTROL_PANEL, "Console Indirect Lighting")

F_100D:define3PosTumb("LCP_STBY_COMP_LIGHT", devices.LIGHTING, 3016, 445, LIGHT_CONTROL_PANEL, "Standby Compass Light", { positions = { "FUEL QTY & STBY CMP", "OFF", "STBY CMP" } })

F_100D:defineSpringloaded_3PosTumb("LCP_TEST_DIM", devices.LIGHTING, 3017, 3017, 446, LIGHT_CONTROL_PANEL, "Indicator Lights Test", { positions = { "DIM", "OFF", "BRIGHT" } })
F_100D:defineSpringloaded_3PosTumb("LCP_BRIGHT_DIM", devices.LIGHTING, 3018, 3018, 447, LIGHT_CONTROL_PANEL, "Indicator Lights Brightness", { positions = { "DIM", "OFF", "BRIGHT" } })

F_100D:define3PosTumb("LCP_POS_LIGHT_FLASH", devices.LIGHTING, 3020, 448, LIGHT_CONTROL_PANEL, "Position Light Flash/Steady", { positions = { "STEADY", "OFF", "FLASH" } })
F_100D:defineToggleSwitch("LCP_POS_BRIGHT", devices.LIGHTING, 3021, 449, LIGHT_CONTROL_PANEL, "Position Light Brightness", { positions = { "DIM", "BRIGHT" } })
F_100D:define3PosTumb("LCP_PROBE_LIGHT", devices.LIGHTING, 3019, 450, LIGHT_CONTROL_PANEL, "Probe Light", { positions = { "ALL ON", "OFF", "FUS ONLY" } })

-- Air Conditioning Control Panel

local AIRCON = "Air Conditioning Control Panel"

F_100D:defineMultipositionSwitch("AIRCON_PRESSURE", devices.ECS, 3001, 460, 4, 0.1, AIRCON, "ECS Pressure Control Knob", { positions = { "RAM AIR ON", "OFF", "2.75 PSI", "5.00 PSI" } })
F_100D:definePotentiometer("AIRCON_AIRFLOW", devices.ECS, 3008, 461, { 0, 1 }, AIRCON, "ECS Airflow Control")
F_100D:definePotentiometer("AIRCON_DEFROST", devices.ECS, 3011, 462, { 0, 1 }, AIRCON, "ECS Defrost")
F_100D:definePotentiometer("AIRCON_CPT_TEMP", devices.ECS, 3003, 464, { 0, 1 }, AIRCON, "ECS Cockpit Temperature")
F_100D:defineMultipositionSwitch("AIRCON_CPT_TEMP_MASTER", devices.ECS, 3006, 465, 4, 0.1, AIRCON, "ECS Cockpit Temperature Master", { positions = { "AUTO", "OFF", "HOT", "COLD" } })

-- Standby Instrument Inverter Switch

local STBY_INV = "Standby Instrument Inverter Switch"

F_100D:defineToggleSwitch("STBY_INV_INST_COVER", devices.ELECTRICAL, 3011, 420, STBY_INV, "Standby Instrument Inverter Cover", { positions = CommonPositions.COVER })
F_100D:defineToggleSwitch("STBY_INV_INST_SWITCH", devices.ELECTRICAL, 3013, 421, STBY_INV, "Standby Instrument Inverter")

-- Navigation Computer

local NAV_COMPUTER = "Navigation Computer"

F_100D:defineToggleSwitch("NAV_COMPUTER_SHOW", devices.JET_COMPUTER, 3001, 430, NAV_COMPUTER, "Show/Hide")
F_100D:defineToggleSwitch("NAV_COMPUTER_FLIP", devices.JET_COMPUTER, 3003, 431, NAV_COMPUTER, "Flip Sides")
F_100D:defineRotary("NAV_COMPUTER_NAV", devices.JET_COMPUTER, 3005, 432, NAV_COMPUTER, "Adjust Navigation Card")
F_100D:defineRotary("NAV_COMPUTER_DRIFT", devices.JET_COMPUTER, 3008, 433, NAV_COMPUTER, "Adjust Drift Card")

-- Flight Control Emergency Hydraulic Pump Lever

local FLT_EMRG_HYD_PUMP = "Flight Control Emergency Hydraulic Pump Lever"

F_100D:defineToggleSwitch("FLT_CTRL_EMERGENCY_HYD", devices.HYDRAULICS, 3023, 458, FLT_EMRG_HYD_PUMP, "Flight Control Emergency Hydraulic Pump")

-- Cockpit Pressure Altitude Indicator

local CABIN_PRES = "Cockpit Pressure Altitude Indicator"

F_100D:defineFloat("CABIN_PRESS_ALT", 484, { 0, 1 }, CABIN_PRES, "Cockpit Pressure Altitude Indicator")

-- Interphone / DC Fuel Boost Pump Test Switch

local INTERPHONE_BOOST_TEST = "Interphone / DC Fuel Boost Pump Test Switch"

F_100D:defineToggleSwitch("IP_BT_INTERPHONE", devices.INTERCOM, 3004, 802, INTERPHONE_BOOST_TEST, "Interphone")
F_100D:defineToggleSwitchManualRange("IP_BT_BOOST_PUMP_TEST", devices.FUEL, 3015, 482, { 1, 0 }, INTERPHONE_BOOST_TEST, "Fuel Boost Pump Test")

-- Right Circuit Breaker Panel

local RIGHT_CB_PANEL = "Right Circuit Breaker Panel"

F_100D:defineToggleSwitch("RIGHT_CB_LABS_SIGHT", devices.ELECTRICAL, 3088, 750, RIGHT_CB_PANEL, "CB LABS & Sight")
F_100D:defineToggleSwitch("RIGHT_CB_ARN6_DC", devices.ELECTRICAL, 3089, 751, RIGHT_CB_PANEL, "CB ARN-6 DC Power")
F_100D:defineToggleSwitch("RIGHT_CB_APX_DC", devices.ELECTRICAL, 3090, 752, RIGHT_CB_PANEL, "CB APX-72 DC Power")
F_100D:defineToggleSwitch("RIGHT_CB_APX_AC", devices.ELECTRICAL, 3091, 753, RIGHT_CB_PANEL, "CB APX-72 AC Power")
F_100D:defineToggleSwitch("RIGHT_CB_LABS_AC", devices.ELECTRICAL, 3092, 754, RIGHT_CB_PANEL, "CB LABS AC Power")
F_100D:defineToggleSwitch("RIGHT_CB_ARN21_AC", devices.ELECTRICAL, 3093, 755, RIGHT_CB_PANEL, "CB ARN-21 AC Power")
F_100D:defineToggleSwitch("RIGHT_CB_ARN21_DC", devices.ELECTRICAL, 3094, 756, RIGHT_CB_PANEL, "CB ARN-21 DC Power")
F_100D:defineToggleSwitch("RIGHT_CB_ARC34_CMD", devices.ELECTRICAL, 3095, 757, RIGHT_CB_PANEL, "CB ARC-34 Command")
F_100D:defineToggleSwitch("RIGHT_CB_AIC_DC", devices.ELECTRICAL, 3096, 758, RIGHT_CB_PANEL, "CB AIC-10 DC Power")
F_100D:defineToggleSwitch("RIGHT_CB_MODE_SEL", devices.ELECTRICAL, 3097, 759, RIGHT_CB_PANEL, "CB Mode Selector")
F_100D:defineToggleSwitch("RIGHT_CB_ARA_DC", devices.ELECTRICAL, 3098, 760, RIGHT_CB_PANEL, "CB ARA-50 DC Power")
F_100D:defineToggleSwitch("RIGHT_CB_SIGHT_PWR", devices.ELECTRICAL, 3099, 761, RIGHT_CB_PANEL, "CB Sight Power")
F_100D:defineToggleSwitch("RIGHT_CB_AWE_AC", devices.ELECTRICAL, 3100, 762, RIGHT_CB_PANEL, "CB AWE-1 AC Power")
F_100D:defineToggleSwitch("RIGHT_CB_SIGHT_AC", devices.ELECTRICAL, 3101, 763, RIGHT_CB_PANEL, "CB Sight AC Power")
F_100D:defineToggleSwitch("RIGHT_CB_SIGHT_HEAT1", devices.ELECTRICAL, 3102, 764, RIGHT_CB_PANEL, "CB Sight Heater 1")
F_100D:defineToggleSwitch("RIGHT_CB_SIGHT_HEAT2", devices.ELECTRICAL, 3103, 765, RIGHT_CB_PANEL, "CB Sight Heater 2")
F_100D:defineToggleSwitch("RIGHT_CB_SST_DC", devices.ELECTRICAL, 3104, 766, RIGHT_CB_PANEL, "CB SST-181X DC Power")
F_100D:defineToggleSwitch("RIGHT_CB_AWE_DC", devices.ELECTRICAL, 3105, 767, RIGHT_CB_PANEL, "CB AWE-1 DC Power")

-- Right Aft Circuit Breaker Panel

local RIGHT_AFT_CB_PANEL = "Right Aft Circuit Breaker Panel"

F_100D:defineToggleSwitch("RIGHT_AFT_CB_ACPC", devices.ELECTRICAL, 3106, 770, RIGHT_AFT_CB_PANEL, "CB AC Power Control")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_IAPF", devices.ELECTRICAL, 3107, 771, RIGHT_AFT_CB_PANEL, "CB Instrument AC Power Failure")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_IIC", devices.ELECTRICAL, 3108, 772, RIGHT_AFT_CB_PANEL, "CB Instrument Inverter Control")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_GYRO_COMPASS", devices.ELECTRICAL, 3109, 773, RIGHT_AFT_CB_PANEL, "CB Gyro Compass")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_QRC_PWR", devices.ELECTRICAL, 3110, 774, RIGHT_AFT_CB_PANEL, "CB QRC-160 Power")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_GVAI", devices.ELECTRICAL, 3111, 775, RIGHT_AFT_CB_PANEL, "CB Guide Vane Anti-Ice")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_PHFM", devices.ELECTRICAL, 3112, 776, RIGHT_AFT_CB_PANEL, "CB Pitot & Face Mask Heat")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_SEAT_ACT", devices.ELECTRICAL, 3113, 777, RIGHT_AFT_CB_PANEL, "CB Seat Actuator")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_SPARE1", devices.ELECTRICAL, 3114, 778, RIGHT_AFT_CB_PANEL, "CB Spare 1")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_SPARE2", devices.ELECTRICAL, 3124, 768, RIGHT_AFT_CB_PANEL, "CB Spare 2")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_BEACON_LIGHTS", devices.ELECTRICAL, 3115, 779, RIGHT_AFT_CB_PANEL, "CB Beacon Lights")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_POS_FUSE", devices.ELECTRICAL, 3116, 780, RIGHT_AFT_CB_PANEL, "CB Position & Fuselage Light")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_CWILT", devices.ELECTRICAL, 3117, 781, RIGHT_AFT_CB_PANEL, "CB Caution Warning & Indicator Lights Test")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_SCCI", devices.ELECTRICAL, 3118, 782, RIGHT_AFT_CB_PANEL, "CB Standby Compass & Console Indirect Light")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_CONSOLE_FLOOD", devices.ELECTRICAL, 3119, 783, RIGHT_AFT_CB_PANEL, "CB Console Flood Light")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_INST_FLOOD", devices.ELECTRICAL, 3120, 784, RIGHT_AFT_CB_PANEL, "CB Instrument Flood Light")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_THUNDERSTORM", devices.ELECTRICAL, 3121, 785, RIGHT_AFT_CB_PANEL, "CB Thunderstorm Light")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_UASW", devices.ELECTRICAL, 3122, 786, RIGHT_AFT_CB_PANEL, "CB Utility & Anti-Skid Warning")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_BAE", devices.ELECTRICAL, 3123, 787, RIGHT_AFT_CB_PANEL, "CB Bleed Air Emergency")

-- General
-- Interior Lights

-- Interior Model

-- Exterior Lights

-- Exterior Model

-- Radios

return F_100D
