-- Global Text Variables
ZL_SET_ALTTP            = "ALTTP: A Link to the Past"
ZL_SET_OOT              = "OOT: Ocarina of Time Orchestrated"
ZL_SET_TP               = "TP: Twilight Princess"

-- General Global Variables
-- Read from the TOC's ## Version so the login message can never go stale
local ZL_GetAddOnMetadata = (C_AddOns and C_AddOns.GetAddOnMetadata) or GetAddOnMetadata
ZL_AddonVersion         = "|cff00ff00" .. (ZL_GetAddOnMetadata and ZL_GetAddOnMetadata("ZeldaLoot_Classic", "Version") or "?") .. "|r"
ZL_AddonName            = "ZeldaLoot Classic"
ZL_AddonColor           = "|cff00ffff"
ZL_soundHandle          = 0

ZL_TOOLTIP_ANCHOR       = "ANCHOR_RIGHT"

-- Sound Set Constants
ZL_SOUND_SETS = {
	[0] = "ALTTP",
	[1] = "OOT",
	[2] = "TP"
}

ZL_SOUND_SET_IDS = {
	ALTTP = 0,
	OOT = 1,
	TP = 2
}

ZL_SOUND_COUNTS = {
	ALTTP = 5,
	OOT = 4,
	TP = 5
}

-- Quality index to group name mapping
ZL_QUALITY_GROUPS = {
	[2] = "green",
	[3] = "blue",
	[4] = "purple",
	[5] = "orange"
}

-- Config version for migration
ZL_CONFIG_VERSION = 2

-- Length in seconds of each bundled sound (the same audio in every format), so
-- a temporarily-scaled channel volume is kept for exactly as long as it plays.
ZL_SOUND_DURATIONS = {
	ALTTP = { 5.2, 5.1, 5.5, 17.0, 1.3 },
	OOT   = { 3.3, 2.9, 4.2, 16.0 },
	TP    = { 3.3, 4.0, 3.6, 6.9, 20.0 },
}

-- Extra seconds after a sound ends before the scaled volume is restored
ZL_VOLUME_RESTORE_MARGIN = 1

-- Volume setting (0-100%) for new or migrated configs
ZL_DEFAULT_VOLUME = 100