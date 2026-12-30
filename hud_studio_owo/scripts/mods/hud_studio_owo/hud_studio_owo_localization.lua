local mod = get_mod("hud_studio_owo")

return {
	mod_name = {
		en = "HUD Studio - Opposition within Oligarchy, Hussies Under Duress (OwO HUD)",
	},
	mod_description = {
		en = "HUD Studio block library for minimalist, contextual displays.",
	},
	enable_debug_mode = {
		en = "Enable Debug Mode",
	},
	enable_debug_mode_description = {
		en = "Prints more text about the mod in-game and in the console log. Not intended for typical use.",
	},
	custom_thresholds = {
		en = "Custom Thresholds",
	},
	ally_icon_show_low_health = {
		en = "Ally Icons - Health Icon Visibility",
	},
	ally_icon_show_low_health_description = {
		en = "How much health the given player should be at or below, to make the health icon visible, regardless of wounds. If you don't care, set this to 0. There's still the other conditions (such as being on the last wound).",
	},
	team_threshold_health_missing = {
		en = "Medipack Visibility - Team Missing Health",
	},
	team_threshold_health_missing_description = {
		en = "How much raw health the team is missing before carried medipack icons are shown. Does not count corruption.",
	},
	team_threshold_ammo_real_low = {
		en = "Ammo Crate Visibilty - Ammo is Critically Low",
	},
	team_threshold_ammo_real_low_description = {
		en = "A player with this percentage or lower of ammo is critically low.",
	},
	team_number_of_players_ammo_half = {
		en = "Ammo Crate Visibilty - Amount of Players with Below Half Ammo",
	},
	team_number_of_players_ammo_real_low = {
		en = "Ammo Crate Visibilty - Amount of Players with Critically Low Ammo",
	},
	player_show_faith_threshold_flash = {
		en = "Player Panel - Show Faith Bar on Use When Below",
	},
}
