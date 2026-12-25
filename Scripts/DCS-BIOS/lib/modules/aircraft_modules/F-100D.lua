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

-- Drop Tank Panel

-- TRP Timer

-- LADD Release Timer

-- Foot Warmer

-- Seat

-- Stick

-- Rudder Pedals

local RUDDER_PED = "Rudder Pedals"

F_100D:defineFloat("RUDDER_PEDALS", 10, { -1, 1 }, RUDDER_PED, "Rudder Pedals")

-- Left Side
-- Left Circuit Breaker Panel

-- Speed Brake Emergency Dump Lever

-- Canopy Switch

-- LABS Y/R Gyro Check / Arresting Hook Panel

-- Pylon Loading Control Panel

-- Missile Control Panel

-- Anti G Suit Pressure Regulating Valve

-- Camera Control Panel

-- Spare Lamps Panel

-- Armament Control Panel

-- External Load Auxiliary Release Panel

-- Command Radio Control Panel

-- Seek Silence Control Panel

-- AWRS Control Panel

-- Throttle

-- Flaps Handle

-- Flaps Emergency Switch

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

-- Canopy Alternate Emergency Jettison Handle

local CANOPY_ALT_JETT = "Canopy Alternate Emergency Jettison Handle"

F_100D:defineToggleSwitch("CANOPY_JETT_PIN", devices.CANOPY, 3003, 542, CANOPY_ALT_JETT, "Canopy Jettison Handle Pin")
F_100D:defineToggleSwitch("CANOPY_JETT_LOCK", devices.CANOPY, 3005, 541, CANOPY_ALT_JETT, "Canopy Jettison Handle Lock")
F_100D:definePushButton("CANOPY_JETT_HANDLE", devices.CANOPY, 3007, 540, CANOPY_ALT_JETT, "Canopy Jettison Handle")

-- IFF/SIF Control Panel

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

-- General
-- Interior Lights

-- Interior Model

-- Exterior Lights

-- Exterior Model

-- Radios

return F_100D
