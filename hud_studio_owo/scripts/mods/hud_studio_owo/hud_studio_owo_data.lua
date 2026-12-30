local mod = get_mod("hud_studio_owo")

return {
	name = mod:localize("mod_name"),
	description = mod:localize("mod_description"),
	is_togglable = true,
	options = { 
		widgets = {
			{
				setting_id = "enable_debug_mode",
				type = "checkbox",
				default_value = false,
			},
			{
				setting_id = "custom_thresholds",
				type = "group",
				sub_widgets = {
					{
						setting_id = "ally_icon_show_low_health",
						type = "numeric",
						default_value = 100,
						range = {1, 200},
					},
					{
						setting_id = "team_threshold_health_missing",
						type = "numeric",
						default_value = 350,
						range = {1, 800},
					},
					{
						setting_id = "team_threshold_ammo_real_low",
						type = "numeric",
						default_value = 20,
						range = {1, 49},
					},
					{
						setting_id = "team_number_of_players_ammo_half",
						type = "numeric",
						default_value = 3,
						range = {1, 4},
					},
					{
						setting_id = "team_number_of_players_ammo_real_low",
						type = "numeric",
						default_value = 2,
						range = {1, 4},
					},
					{
						setting_id = "player_show_faith_threshold_flash",
						type = "numeric",
						default_value = 60,
						range = {1, 125},
					},
				},
			},
		},
	}
}
