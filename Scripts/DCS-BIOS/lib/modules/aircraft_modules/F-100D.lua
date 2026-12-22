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

local WCLP = "Indicator and Caution Light Panel"

F_100D:definePushButton("IFF_CAUTION_BTN", devices.IFF, 3012, 580, WCLP, "IFF Caution Light Button")
F_100D:definePotentiometer("IFF_CAUTION_BTN_DIM", devices.IFF, 3013, 581, { 0, 1 }, WCLP, "IFF Caution Light Dimmer")
F_100D:defineFloat("IFF_CAUTION_BTN_LIGHT", 582, { 0, 1 }, WCLP, "IFF Caution Indicator Light")

F_100D:definePushButton("WCLP_001_BUTTON", devices.LIGHTING, 3029, 650, WCLP, "Guide Vane Warning Button")
F_100D:definePushButton("WCLP_002_BUTTON", devices.LIGHTING, 3030, 651, WCLP, "Anti Skid Warning Button")
F_100D:definePushButton("WCLP_003_BUTTON", devices.LIGHTING, 3031, 652, WCLP, "Heat Vent Overheat Warning Button")
F_100D:definePushButton("WCLP_004_BUTTON", devices.LIGHTING, 3032, 653, WCLP, "Engine Oil Warning Button")
F_100D:definePushButton("WCLP_005_BUTTON", devices.LIGHTING, 3033, 654, WCLP, "Emer Fuel Reg Warning Button")
F_100D:definePushButton("WCLP_006_BUTTON", devices.LIGHTING, 3034, 655, WCLP, "Flight Sys Fail Warning Button")
F_100D:definePushButton("WCLP_007_BUTTON", devices.LIGHTING, 3035, 656, WCLP, "Inst Power Off Warning Button")
F_100D:definePushButton("WCLP_008_BUTTON", devices.LIGHTING, 3036, 657, WCLP, "AC Generator Warning Button")
F_100D:definePushButton("WCLP_009_BUTTON", devices.LIGHTING, 3037, 658, WCLP, "DC Generator Warning Button")
F_100D:definePushButton("WCLP_010_BUTTON", devices.LIGHTING, 3038, 659, WCLP, "Equip Air Overheat Warning Button")
F_100D:definePushButton("WCLP_011_BUTTON", devices.LIGHTING, 3039, 660, WCLP, "Drop Tank Empty Warning Button")
F_100D:definePushButton("WCLP_012_BUTTON", devices.LIGHTING, 3040, 661, WCLP, "AAR Ready Warning Button")

F_100D:defineFloat("WCLP_001_LIGHT", 620, { 0, 1 }, WCLP, "Guide Vane Warning Light")
F_100D:defineFloat("WCLP_002_LIGHT", 621, { 0, 1 }, WCLP, "Anti Skid Warning Light")
F_100D:defineFloat("WCLP_003_LIGHT", 622, { 0, 1 }, WCLP, "Heat Vent Overheat Warning Light")
F_100D:defineFloat("WCLP_004_LIGHT", 623, { 0, 1 }, WCLP, "Engine Oil Warning Light")
F_100D:defineFloat("WCLP_005_LIGHT", 624, { 0, 1 }, WCLP, "Emer Fuel Reg Warning Light")
F_100D:defineFloat("WCLP_006_LIGHT", 625, { 0, 1 }, WCLP, "Flight Sys Fail Warning Light")
F_100D:defineFloat("WCLP_007_LIGHT", 626, { 0, 1 }, WCLP, "Inst Power Off Warning Light")
F_100D:defineFloat("WCLP_008_LIGHT", 627, { 0, 1 }, WCLP, "AC Generator Warning Light")
F_100D:defineFloat("WCLP_009_LIGHT", 628, { 0, 1 }, WCLP, "DC Generator Warning Light")
F_100D:defineFloat("WCLP_010_LIGHT", 629, { 0, 1 }, WCLP, "Equip Air Overheat Warning Light")
F_100D:defineFloat("WCLP_011_LIGHT", 631, { 0, 1 }, WCLP, "Drop Tank Empty Warning Light")
F_100D:defineFloat("WCLP_012_LIGHT", 632, { 0, 1 }, WCLP, "AAR Ready Warning Light")

-- Electrical Control Panel

-- Oxygen Regulator Control Panel

-- Liquid Oxygen Gauge

-- Canopy Alternate Emergency Jettison Handle

-- IFF/SIF Control Panel

-- Radio Compass Control Panel

-- TACAN Control Panel

-- J-4 Compass Control Panel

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

-- Standby Instrument Inverter Switch

-- Navigation Computer

-- Flight Control Emergency Hydraulic Pump Lever

local FLT_EMRG_HYD_PUMP = "Flight Control Emergency Hydraulic Pump Lever"

F_100D:defineToggleSwitch("FLT_CTRL_EMERGENCY_HYD", devices.HYDRAULICS, 3023, 458, FLT_EMRG_HYD_PUMP, "Flight Control Emergency Hydraulic Pump")

-- Cockpit Pressure Altitude Indicator

local CABIN_PRES = "Cockpit Pressure Altitude Indicator"

F_100D:defineFloat("CABIN_PRESS_ALT", 484, { 0, 1 }, CABIN_PRES, "Cockpit Pressure Altitude Indicator")

-- Interphone / DC Fuel Boost Pump Test Switch

-- Right Circuit Breaker Panel

-- General
-- Interior Lights

-- Interior Model

-- Exterior Lights

-- Exterior Model

-- Radios

return F_100D
