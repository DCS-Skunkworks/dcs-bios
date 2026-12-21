module("F100D", package.seeall)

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

-- Vertical Velocity Indicator

-- Turn-and-Slip Indicator

-- Accelerometer

-- Oil Pressure Gauge

-- Clock

-- Master Heading Indicator

-- Radio Magnetic Indicator

-- Altimeter

-- LABS Dive-and-Roll Indicator

-- Exhaust Temperature Gauge

-- Tachometer

-- Sight Selector Unit

-- TACAN Range Indicator

-- Course Indicator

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

-- Electrical Control Panel

-- Oxygen Regulator Control Panel

-- Liquid Oxygen Gauge

-- Canopy Alternate Emergency Jettison Handle

-- IFF/SIF Control Panel

-- Radio Compass Control Panel

-- TACAN Control Panel

-- J-4 Compass Control Panel

-- Exterior Floodlight / Anticollision Light Panel

-- Lighting Control Panel

-- Air Conditioning Control Panel

-- Standby Instrument Inverter Switch

-- Navigation Computer

-- Flight Control Emergency Hydraulic Pump Lever

-- Cockpit Pressure Altitude Indicator

-- Interphone / DC Fuel Boost Pump Test Switch

-- Right Circuit Breaker Panel

local RIGHT_CBP = "Right Circuit Breaker Panel"

F_100D:defineToggleSwitch("RIGHT_CB_LABS_SIGHT", devices.ELECTRICAL, 3088, 750, RIGHT_CBP, "CB LABS & Sight")
F_100D:defineToggleSwitch("RIGHT_CB_ARN6_DC", devices.ELECTRICAL, 3089, 751, RIGHT_CBP, "CB ARN-6 DC Power")
F_100D:defineToggleSwitch("RIGHT_CB_APX_DC", devices.ELECTRICAL, 3090, 752, RIGHT_CBP, "CB APX-72 DC Power")
F_100D:defineToggleSwitch("RIGHT_CB_APX_AC", devices.ELECTRICAL, 3091, 753, RIGHT_CBP, "CB APX-72 AC Power")
F_100D:defineToggleSwitch("RIGHT_CB_LABS_AC", devices.ELECTRICAL, 3092, 754, RIGHT_CBP, "CB LABS AC Power")
F_100D:defineToggleSwitch("RIGHT_CB_ARN21_AC", devices.ELECTRICAL, 3093, 755, RIGHT_CBP, "CB ARN-21 AC Power")
F_100D:defineToggleSwitch("RIGHT_CB_ARN21_DC", devices.ELECTRICAL, 3094, 756, RIGHT_CBP, "CB ARN-21 DC Power")
F_100D:defineToggleSwitch("RIGHT_CB_ARC34_CMD", devices.ELECTRICAL, 3095, 757, RIGHT_CBP, "CB ARC-34 Command")
F_100D:defineToggleSwitch("RIGHT_CB_AIC_DC", devices.ELECTRICAL, 3096, 758, RIGHT_CBP, "CB AIC-10 DC Power")
F_100D:defineToggleSwitch("RIGHT_CB_MODE_SEL", devices.ELECTRICAL, 3097, 759, RIGHT_CBP, "CB Mode Selector")
F_100D:defineToggleSwitch("RIGHT_CB_ARA_DC", devices.ELECTRICAL, 3098, 760, RIGHT_CBP, "CB ARA-50 DC Power")
F_100D:defineToggleSwitch("RIGHT_CB_SIGHT_PWR", devices.ELECTRICAL, 3099, 761, RIGHT_CBP, "CB Sight Power")
F_100D:defineToggleSwitch("RIGHT_CB_AWE_AC", devices.ELECTRICAL, 3100, 762, RIGHT_CBP, "CB AWE-1 AC Power")
F_100D:defineToggleSwitch("RIGHT_CB_SIGHT_AC", devices.ELECTRICAL, 3101, 763, RIGHT_CBP, "CB Sight AC Power")
F_100D:defineToggleSwitch("RIGHT_CB_SIGHT_HEAT1", devices.ELECTRICAL, 3102, 764, RIGHT_CBP, "CB Sight Heater 1")
F_100D:defineToggleSwitch("RIGHT_CB_SIGHT_HEAT2", devices.ELECTRICAL, 3103, 765, RIGHT_CBP, "CB Sight Heater 2")
F_100D:defineToggleSwitch("RIGHT_CB_SST_DC", devices.ELECTRICAL, 3104, 766, RIGHT_CBP, "CB SST-181X DC Power")
F_100D:defineToggleSwitch("RIGHT_CB_AWE_DC", devices.ELECTRICAL, 3105, 767, RIGHT_CBP, "CB AWE-1 DC Power")

-- Right Aft Circuit Breaker Panel

local RIGHT_AFT_CBP = "Right Aft Circuit Breaker Panel"

F_100D:defineToggleSwitch("RIGHT_AFT_CB_ACPC", devices.ELECTRICAL, 3106, 770, RIGHT_AFT_CBP, "CB AC Power Control")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_IAPF", devices.ELECTRICAL, 3107, 771, RIGHT_AFT_CBP, "CB Instrument AC Power Failure")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_IIC", devices.ELECTRICAL, 3108, 772, RIGHT_AFT_CBP, "CB Instrument Inverter Control")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_GYRO_COMPASS", devices.ELECTRICAL, 3109, 773, RIGHT_AFT_CBP, "CB Gyro Compass")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_QRC_PWR", devices.ELECTRICAL, 3110, 774, RIGHT_AFT_CBP, "CB QRC-160 Power")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_GVAI", devices.ELECTRICAL, 3111, 775, RIGHT_AFT_CBP, "CB Guide Vane Anti-Ice")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_PHFM", devices.ELECTRICAL, 3112, 776, RIGHT_AFT_CBP, "CB Pitot & Face Mask Heat")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_SEAT_ACT", devices.ELECTRICAL, 3113, 777, RIGHT_AFT_CBP, "CB Seat Actuator")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_SPARE1", devices.ELECTRICAL, 3114, 778, RIGHT_AFT_CBP, "CB Spare 1")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_SPARE2", devices.ELECTRICAL, 3124, 768, RIGHT_AFT_CBP, "CB Spare 2")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_BEACON_LIGHTS", devices.ELECTRICAL, 3115, 779, RIGHT_AFT_CBP, "CB Beacon Lights")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_POS_FUSE", devices.ELECTRICAL, 3116, 780, RIGHT_AFT_CBP, "CB Position & Fuselage Light")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_CWILT", devices.ELECTRICAL, 3117, 781, RIGHT_AFT_CBP, "CB Caution Warning & Indicator Lights Test")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_SCCI", devices.ELECTRICAL, 3118, 782, RIGHT_AFT_CBP, "CB Standby Compass & Console Indirect Light")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_CONSOLE_FLOOD", devices.ELECTRICAL, 3119, 783, RIGHT_AFT_CBP, "CB Console Flood Light")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_INST_FLOOD", devices.ELECTRICAL, 3120, 784, RIGHT_AFT_CBP, "CB Instrument Flood Light")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_THUNDERSTORM", devices.ELECTRICAL, 3121, 785, RIGHT_AFT_CBP, "CB Thunderstorm Light")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_UASW", devices.ELECTRICAL, 3122, 786, RIGHT_AFT_CBP, "CB Utility & Anti-Skid Warning")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_BAE", devices.ELECTRICAL, 3123, 787, RIGHT_AFT_CBP, "CB Bleed Air Emergency")

-- General
-- Interior Lights

-- Interior Model

-- Exterior Lights

-- Exterior Model

-- Radios

return F_100D
