local zl = {};

local function printCmd(cmd, desc)
	print('|cffffaa00/zl ' .. cmd .. '|r- ' .. desc)
	print('|cffffaa00/zeldaloot ' .. cmd .. '|r- ' .. desc)
end

local function testSound(index, text)
	if (Get_sound_volume() == 0) then
		ZL_Print(ZL_SLASH_TEST_MUTED)
		return
	end
	Test_zl_sound(index)
	ZL_Print(text)
end

function zl.SlashCommandHandler(msg)
	-- "/zl Debug" and "/zl test green " work the same as "/zl debug"
	msg = string.lower((msg or ""):match("^%s*(.-)%s*$"))

	if (msg == 'help' or msg == '?' or msg == 'h') then
		ZL_Print(ZL_SLASH_COMMANDS)
		printCmd('', ZL_SLASH_OPEN_SETTINGS)
		printCmd('dump ', ZL_SLASH_DUMP_CONFIG)
		printCmd('debug ', ZL_SLASH_DEBUG)
		printCmd('[warnings|warning|warn] ', ZL_SLASH_WARNINGS)
		printCmd('ext ', ZL_SLASH_EXT)
		printCmd('ext [wav|ogg|mp3] ', ZL_SLASH_EXT_2)
		print(ZL_SLASH_EXT_EXTRA)
		printCmd('channel [Master|SFX|Music|Ambience|Dialog] ', ZL_SLASH_CHANNELS)
		print(ZL_SLASH_CHANNELS_EXTRA)
		printCmd('reset ', ZL_SLASH_RESETS)
		printCmd('bug ', 'Where to send error reports (the Snag addon)')
		print('|cffffaa00/zl test [green|blue|purple|orange] |r- ' .. ZL_SLASH_TEST)
	elseif (msg == 'dump') then
		Dump_config(msg)
	elseif (msg == 'debug') then
		if (ZL_debug_bool) then
			ZL_debug_bool = false
			ZL_Print(ZL_SLASH_DEBUG_DISABLED)
		else
			ZL_debug_bool = true
			ZL_Print(ZL_SLASH_DEBUG_ENABLED)
		end
		Sync_panel_widgets()
	elseif (msg == 'warnings' or msg == 'warning' or msg == 'warn') then
		if (ZL_warning_bool) then
			ZL_warning_bool = false
			ZL_Print(ZL_SLASH_WARNING_DISABLED)
		else
			ZL_warning_bool = true
			ZL_Print(ZL_SLASH_WARNING_ENABLED)
		end
		Sync_panel_widgets()
	elseif (msg:find('^ext')) then
		local msgLower = string.lower(msg)
		if (msgLower:find('mp3')) then
			ZL_config["settings"]["ext"] = "mp3"
			ZL_Print(ZL_SLASH_MP3)
		elseif (msgLower:find('wav')) then
			ZL_config["settings"]["ext"] = "wav"
			ZL_Print(ZL_SLASH_WAV)
		elseif (msgLower:find('ogg')) then
			ZL_config["settings"]["ext"] = "ogg"
			ZL_Print(ZL_SLASH_OGG)
		elseif (ZL_config["settings"]["ext"] == "wav") then
			ZL_config["settings"]["ext"] = "ogg"
			ZL_Print(ZL_SLASH_OGG)
		else
			ZL_config["settings"]["ext"] = "wav"
			ZL_Print(ZL_SLASH_WAV)
		end
		Sync_panel_widgets()
	elseif (msg:find('^channel')) then
		local msgLower = string.lower(msg)
		if (msgLower:find('master')) then
			ZL_config["settings"]["channel"] = "Master"
			ZL_Print(ZL_SLASH_MASTER)
		elseif (msgLower:find('sfx')) then
			ZL_config["settings"]["channel"] = "SFX"
			ZL_Print(ZL_SLASH_SFX)
		elseif (msgLower:find('music')) then
			ZL_config["settings"]["channel"] = "Music"
			ZL_Print(ZL_SLASH_MUSIC)
		elseif (msgLower:find('ambience')) then
			ZL_config["settings"]["channel"] = "Ambience"
			ZL_Print(ZL_SLASH_AMBIENCE)
		elseif (msgLower:find('dialog')) then
			ZL_config["settings"]["channel"] = "Dialog"
			ZL_Print(ZL_SLASH_DIALOG)
		elseif (msg == 'channel') then
			ZL_config["settings"]["channel"] = "SFX"
			ZL_Print(ZL_SLASH_DEFAULT)
		else
			-- Not a channel: change nothing and list the real ones
			ZL_Print(ZL_SLASH_CHANNELS_EXTRA)
		end
		Sync_panel_widgets()
	elseif (msg == 'bug' or msg:find('^bug%s')) then
		-- Error reports come from the Snag addon now (## X-Snag in the TOCs).
		if (SlashCmdList and SlashCmdList.SNAG) then
			ZL_Print('Bug reports moved to Snag: type /snag.')
		else
			ZL_Print('Install Snag to send bug reports.')
		end
	elseif (msg == 'reset') then
		Reset_config(true)
	elseif (msg:find('^test')) then
		local msgLower = string.lower(msg)
		if (msgLower:find('green')) then
			testSound(2, ZL_SLASH_TEST_GREEN)
		elseif (msgLower:find('blue')) then
			testSound(3, ZL_SLASH_TEST_BLUE)
		elseif (msgLower:find('purple') or msgLower:find('epic')) then
			testSound(4, ZL_SLASH_TEST_PURPLE)
		elseif (msgLower:find('orange') or msgLower:find('legendary')) then
			testSound(5, ZL_SLASH_TEST_ORANGE)
		else
			ZL_Print(ZL_SLASH_TEST_USAGE)
		end
	elseif (InCombatLockdown()) then
		-- Blizzard doesn't let addons open the settings window in combat
		ZL_Print(ZL_SLASH_COMBAT)
	else
		-- The settings panel looks categories up by ID, not by the category table
		if Settings and Settings.OpenToCategory and ZL_SettingsCategory then
			Settings.OpenToCategory(ZL_SettingsCategory:GetID())
		elseif InterfaceOptionsFrame_OpenToCategory then
			InterfaceOptionsFrame_OpenToCategory(ZL_AddonName)
		end
	end
end

SLASH_ZELDALOOT1 = "/zl";
SLASH_ZELDALOOT2 = "/zeldaloot";
SlashCmdList["ZELDALOOT"] = zl.SlashCommandHandler;