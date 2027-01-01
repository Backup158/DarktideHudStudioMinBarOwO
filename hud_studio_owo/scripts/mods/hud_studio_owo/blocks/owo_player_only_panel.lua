return {
	design_aspect = 1.7777777777777777,
	design_hud_scale = 0.59999999999999998,
	design_resolution = {
		1920,
		1080,
	},
	gamemodes = {
		expedition = true,
		meatgrinder = true,
		mission = true,
	},
	grid_cols = 0,
	grid_rows = 0,
	label = "OwO Player only Panel",
	library_label = "OwO Player only Panel",
	localizations = {},
	member_id = "owo_player_only_panel",
	mod_version = 12,
	name = "owo_player_only_panel",
	nodes = {
		{
			callbacks = {
				value = {
					text = {
						field = "status.peril_percent",
						kind = "source",
						source = "player_1",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "identity.archetype",
										kind = "source",
										source = "player_1",
									},
									op = "==",
									rhs = {
										kind = "fixed",
										value = "Psyker",
									},
								},
								{
									join = "and",
									lhs = {
										field = "status.peril_percent",
										kind = "source",
										source = "player_1",
									},
									op = ">=",
									rhs = {
										kind = "fixed",
										value = 95,
									},
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			id = "peril_text_appear_at_stricter_condition_copy",
			label = "Peril Text (Appear at stricter condition)",
			offset = {
				-78,
				248,
			},
			style = {
				align = "top_right",
				color = {
					255,
					221,
					120,
					255,
				},
				decimals = 1,
				font_size = 20,
				shadow = true,
				transition = {
					fade_out = 0.40000000000000002,
				},
				visible = false,
			},
			type = "text",
			values = {
				mode = "fixed",
				text = "Text",
			},
		},
		{
			callbacks = {
				value = {
					color = {
						kind = "thresholds",
						thresholds = {
							list = {
								{
									color = {
										17,
										221,
										120,
										255,
									},
									pct = 0,
								},
								{
									color = {
										59,
										221,
										120,
										255,
									},
									pct = 60,
								},
								{
									color = {
										120,
										221,
										120,
										255,
									},
									pct = 80,
								},
								{
									color = {
										156,
										221,
										120,
										255,
									},
									pct = 90,
								},
								{
									color = {
										255,
										221,
										120,
										255,
									},
									pct = 97,
								},
								{
									color = {
										255,
										195,
										15,
										255,
									},
									pct = 100,
								},
							},
							mirror = {
								current = "current",
								max = "max",
							},
							payload = "color",
							scale = "percent",
						},
					},
					current = {
						field = "status.peril_percent",
						kind = "source",
						source = "player_1",
					},
					max = {
						kind = "fixed",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "status.peril_percent",
										kind = "source",
										source = "player_1",
									},
									op = ">=",
									rhs = {
										kind = "fixed",
										value = 66,
									},
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			id = "peril_fade_in_threshold_copy",
			label = "Peril (Fade in threshold)",
			offset = {
				-78,
				248,
			},
			style = {
				color = {
					255,
					120,
					220,
					255,
				},
				fill_material = "content/ui/materials/bars/heavy/fill_electric",
				size = {
					200,
					15,
				},
				transition = {
					fade_out = 0.20000000000000001,
				},
			},
			type = "progress_bar",
			values = {
				current = 60,
				max = 100,
			},
		},
		{
			callbacks = {
				value = {
					current = {
						field = "status.stamina_percent",
						kind = "source",
						source = "player_1",
					},
					segments = {
						field = "status.stamina_max",
						kind = "source",
						source = "player_1",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "status.stamina_percent",
										kind = "source",
										source = "player_1",
									},
									op = "<",
									rhs = {
										kind = "fixed",
										value = 30,
									},
								},
								{
									join = "or",
									lhs = {
										kind = "variable",
										variable = "hotkey_held",
									},
									op = "true",
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			id = "stamina_30",
			label = "Stamina (<30%)",
			offset = {
				-78,
				228,
			},
			style = {
				bg_color = {
					124,
					0,
					0,
					0,
				},
				color = {
					202,
					158,
					158,
					158,
				},
				size = {
					200,
					15,
				},
				transition = {
					fade_in = 0.20000000000000001,
					fade_out = 0.20000000000000001,
				},
			},
			type = "progress_bar",
			values = {
				current = 60,
				max = 100,
				opacity = 1,
			},
		},
		{
			callbacks = {
				value = {
					current = {
						field = "status.health",
						kind = "source",
						source = "player_1",
					},
					max = {
						field = "status.health_max",
						kind = "source",
						source = "player_1",
					},
					segments = {
						field = "status.wounds_max",
						kind = "source",
						source = "player_1",
					},
					visible = {
						kind = "variable",
						variable = "show_health_detail",
					},
				},
			},
			id = "health_30_or_change",
			label = "Health (<30% or change)",
			offset = {
				-78,
				208,
			},
			style = {
				color = {
					255,
					255,
					139,
					188,
				},
				orientation = "left_right",
				shape = "straight",
				size = {
					200,
					15,
				},
				transition = {
					fade_out = 0.40000000000000002,
				},
			},
			type = "progress_bar",
			values = {
				current = 60,
				max = 100,
			},
		},
		{
			callbacks = {
				value = {
					current = {
						field = "status.health_gold",
						kind = "source",
						source = "player_1",
					},
					max = {
						field = "status.health_max",
						kind = "source",
						source = "player_1",
					},
					segments = {
						field = "status.wounds_max",
						kind = "source",
						source = "player_1",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "status.health",
										kind = "source",
										source = "player_1",
									},
									op = "changed",
								},
								{
									join = "or",
									lhs = {
										field = "status.health_percent",
										kind = "source",
										source = "player_1",
									},
									op = "<",
									rhs = {
										kind = "fixed",
										value = 30,
									},
								},
								{
									join = "or",
									lhs = {
										kind = "variable",
										variable = "hotkey_held",
									},
									op = "true",
									rhs = {
										kind = "fixed",
										value = "t",
									},
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			id = "gilded_health",
			label = "Gilded Health",
			offset = {
				-78,
				208,
			},
			style = {
				bg_color = {
					0,
					0,
					0,
					0,
				},
				color = {
					255,
					195,
					195,
					0,
				},
				orientation = "right_left",
				shape = "straight",
				size = {
					200,
					7,
				},
				transition = {
					fade_out = 0.40000000000000002,
				},
			},
			type = "progress_bar",
			values = {
				current = 60,
				max = 100,
			},
		},
		{
			callbacks = {
				value = {
					current = {
						field = "status.corruption_percent",
						kind = "source",
						source = "player_1",
					},
					segments = {
						field = "status.wounds_max",
						kind = "source",
						source = "player_1",
					},
					visible = {
						kind = "variable",
						variable = "show_health_detail",
					},
				},
			},
			id = "corruption",
			label = "Corruption",
			offset = {
				-78,
				208,
			},
			style = {
				bg_color = {
					0,
					0,
					0,
					0,
				},
				color = {
					255,
					137,
					56,
					199,
				},
				fill_material = "content/ui/materials/hud/backgrounds/player_health_fill",
				orientation = "right_left",
				size = {
					200,
					15,
				},
				transition = {
					fade_out = 0.40000000000000002,
				},
			},
			type = "progress_bar",
			values = {
				current = 60,
				max = 100,
			},
		},
		{
			callbacks = {
				value = {
					material = {
						kind = "fixed",
					},
					visible = {
						kind = "variable",
						variable = "player_is_unkillable",
					},
				},
			},
			id = "unkillable",
			label = "Unkillable",
			offset = {
				0,
				197,
			},
			style = {
				color = {
					255,
					251,
					147,
					0,
				},
				size = {
					35,
					35,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/icons/difficulty/flat/difficulty_skull_malice",
			},
		},
		{
			callbacks = {
				value = {
					text = {
						field = "status.health",
						kind = "source",
						source = "player_1",
					},
					text3 = {
						field = "status.health_max",
						kind = "source",
						source = "player_1",
					},
					visible = {
						kind = "variable",
						variable = "show_health_detail",
					},
				},
			},
			id = "health_value",
			label = "Health Value",
			offset = {
				-66,
				207,
			},
			style = {
				color = {
					255,
					225,
					220,
					190,
				},
				decimals = 1,
				decimals3 = 1,
				font_size = 16,
				shadow = true,
				transition = {
					fade_out = 0.40000000000000002,
				},
			},
			type = "text",
			values = {
				mode = "fixed",
				mode3 = "fixed",
				text = "Text",
				text2 = " / ",
				value_mode = "chain",
			},
		},
		{
			callbacks = {
				value = {
					bg_color = {
						kind = "thresholds",
						thresholds = {
							current = {
								field = "status.toughness_broken",
								kind = "source",
								source = "player_1",
								value = false,
							},
							list = {
								{
									color = {
										255,
										114,
										0,
										0,
									},
									pct = 0,
								},
								{
									color = {
										124,
										0,
										0,
										0,
									},
									pct = 0,
								},
								{
									color = {
										124,
										0,
										0,
										0,
									},
									pct = 0,
								},
							},
							mirror = {
								current = "current",
								max = "max",
							},
							payload = "color",
							scale = "boolean",
						},
					},
					color = {
						kind = "thresholds",
						thresholds = {
							behaviour = "gradient",
							list = {
								{
									color = {
										255,
										120,
										220,
										255,
									},
									pct = 0,
								},
								{
									color = {
										255,
										120,
										220,
										255,
									},
									pct = 100,
								},
								{
									color = {
										255,
										255,
										255,
										117,
									},
									pct = 110,
								},
								{
									color = {
										255,
										250,
										255,
										78,
									},
									pct = 111,
								},
							},
							mirror = {
								current = "current",
								max = "max",
							},
							payload = "color",
							scale = "percent",
						},
					},
					current = {
						field = "status.toughness",
						kind = "source",
						source = "player_1",
					},
					max = {
						field = "status.toughness_regular_max",
						kind = "source",
						source = "player_1",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "status.toughness_percent",
										kind = "source",
										source = "player_1",
									},
									op = "<",
									rhs = {
										kind = "fixed",
										value = 0.29999999999999999,
									},
								},
								{
									join = "or",
									lhs = {
										field = "effects.toughness_regen_blocked",
										kind = "source",
										source = "player_1",
									},
									op = "true",
								},
								{
									join = "or",
									lhs = {
										kind = "variable",
										variable = "hotkey_held",
									},
									op = "true",
									rhs = {
										kind = "fixed",
										value = "t",
									},
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			id = "toughness_30_or_change",
			label = "Toughness (<30% or change)",
			offset = {
				-78,
				188,
			},
			style = {
				color = {
					255,
					120,
					220,
					255,
				},
				size = {
					200,
					15,
				},
				transition = {
					fade_out = 0.40000000000000002,
				},
			},
			type = "progress_bar",
			values = {
				current = 60,
				max = 100,
			},
		},
		{
			callbacks = {
				value = {
					bg_color = {
						kind = "fixed",
					},
					color = {
						kind = "fixed",
					},
					current = {
						field = "status.toughness",
						kind = "source",
						source = "player_1",
					},
					max = {
						field = "status.toughness_regular_max",
						kind = "source",
						source = "player_1",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "effects.toughness_regen_blocked",
										kind = "source",
										source = "player_1",
									},
									op = "true",
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			id = "toughness_regen_paused",
			label = "Toughness Regen Paused",
			offset = {
				-78,
				188,
			},
			style = {
				bg_color = {
					0,
					0,
					0,
					0,
				},
				color = {
					255,
					251,
					147,
					0,
				},
				fill_flip = "flip_x",
				fill_material = "content/ui/materials/effects/forward_arrows",
				rotation = 0,
				size = {
					200,
					15,
				},
				transition = {
					fade_out = 0.40000000000000002,
				},
			},
			type = "progress_bar",
			values = {
				current = 60,
				max = 100,
			},
		},
		{
			callbacks = {
				value = {
					text = {
						field = "status.toughness",
						kind = "source",
						source = "player_1",
					},
					text2 = {
						kind = "fixed",
					},
					text3 = {
						field = "status.toughness_regular_max",
						kind = "source",
						source = "player_1",
					},
					text5 = {
						field = "status.toughness_percent",
						kind = "source",
						source = "player_1",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "status.toughness_percent",
										kind = "source",
										source = "player_1",
									},
									op = "<",
									rhs = {
										kind = "fixed",
										value = 0.29999999999999999,
									},
								},
								{
									join = "or",
									lhs = {
										kind = "variable",
										variable = "hotkey_held",
									},
									op = "true",
									rhs = {
										kind = "fixed",
										value = "t",
									},
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			id = "toughness_value",
			label = "Toughness Value",
			offset = {
				-66,
				186,
			},
			style = {
				color = {
					255,
					225,
					220,
					190,
				},
				font_size = 16,
				shadow = true,
				transition = {
					fade_out = 0.40000000000000002,
				},
			},
			type = "text",
			values = {
				mode = "fixed",
				mode2 = "fixed",
				mode3 = "fixed",
				mode5 = "fixed",
				text = "Text",
				text2 = " / ",
				text4 = " (",
				text6 = "%)",
				value_mode = "chain",
			},
		},
		{
			callbacks = {
				value = {
					current = {
						field = "ability.progress_percent_to_next_charge",
						kind = "source",
						source = "player_1",
					},
					max = {
						kind = "fixed",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "ability.is_ready",
										kind = "source",
										source = "player_1",
									},
									op = "false",
								},
								{
									join = "and",
									lhs = {
										field = "ability.progress_percent_to_next_charge",
										kind = "source",
										source = "player_1",
									},
									op = ">",
									rhs = {
										kind = "fixed",
										value = 80,
									},
								},
								{
									join = "and",
									lhs = {
										field = "identity.id",
										kind = "source",
										source = "player_1",
									},
									negate = true,
									op = "==",
									rhs = {
										kind = "fixed",
										value = "dauntless",
									},
								},
								{
									join = "or",
									lhs = {
										kind = "variable",
										variable = "hotkey_held",
									},
									op = "true",
									rhs = {
										kind = "fixed",
										value = "t",
									},
								},
								{
									join = "and",
									lhs = {
										field = "identity.id",
										kind = "source",
										source = "player_1",
									},
									negate = true,
									op = "==",
									rhs = {
										kind = "fixed",
										value = "dauntless",
									},
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			id = "time_to_next_ability_80_charged",
			label = "Time to Next Ability (>80% charged)",
			offset = {
				-98,
				188,
			},
			style = {
				color = {
					255,
					134,
					211,
					122,
				},
				fill_material = "content/ui/materials/bars/simple/fill",
				orientation = "bottom_top",
				rotation = 0,
				size = {
					15,
					55,
				},
				transition = {
					fade_out = 0.40000000000000002,
				},
			},
			type = "progress_bar",
			values = {
				current = 60,
				max = 100,
			},
		},
		{
			callbacks = {
				value = {
					current = {
						field = "ability.resource_pool.resource_percent",
						kind = "source",
						source = "player_1",
					},
					max = {
						kind = "fixed",
					},
					visible = {
						body = "setup({\
    player_show_faith_threshold_flash = get_mod(\"hud_studio_owo\"):get(\"player_show_faith_threshold_flash\") or 50,\
})\
\
-- Generated from the Condition Builder.\
local is_ready_1 = sources.player_1.ability.is_ready\
local progress_percent_to_next_charge_2 = sources.player_1.ability.progress_percent_to_next_charge\
local held_3 = vars.hotkey_held\
local resource_4 = sources.player_1.ability.resource_pool and sources.player_1.ability.resource_pool.resource\
local decreased_4 = anim.decreased(state, \"faith_bar_sister_only_visible_4\", resource_4)\
local resource_5 = sources.player_1.ability.resource_pool and sources.player_1.ability.resource_pool.resource\
visible = (\
    (not (is_ready_1 and is_ready_1 ~= 0))\
    and (tonumber(progress_percent_to_next_charge_2) ~= nil and tonumber(progress_percent_to_next_charge_2) > 80)\
    or (held_3 and held_3 ~= 0)\
    -- Decreased and below threshold\
    or decreased_4\
    and (tonumber(resource_5) ~= nil and tonumber(resource_5) < state.player_show_faith_threshold_flash)\
    -- Miraculous Reidfkanymore. The Swan Song. I can't check the buff it seems, so I'll just do unkillable + faith decreasing\
    or (vars.player_is_unkillable and vars.player_is_unkillable ~= 0\
        and decreased_4\
    )\
) and true or false",
						kind = "code",
					},
				},
			},
			classes = {
				dauntless = true,
			},
			id = "faith_bar_sister_only",
			label = "Faith Bar (Sister Only)",
			offset = {
				-98,
				188,
			},
			style = {
				color = {
					255,
					134,
					211,
					122,
				},
				fill_material = "content/ui/materials/bars/simple/fill",
				orientation = "bottom_top",
				rotation = 0,
				size = {
					15,
					55,
				},
				transition = {
					fade_out = 0.80000000000000004,
					linger = 0.20000000000000001,
				},
			},
			type = "progress_bar",
			values = {
				current = 60,
				max = 100,
			},
		},
		{
			callbacks = {
				value = {
					text = {
						field = "ability.resource_pool.resource",
						kind = "source",
						source = "player_1",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										kind = "variable",
										variable = "hotkey_held",
									},
									op = "true",
									rhs = {
										kind = "fixed",
										value = "t",
									},
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			classes = {
				dauntless = true,
			},
			id = "faith_value_detail_sister_only",
			label = "Faith Value Detail (Sister Only)",
			offset = {
				-121,
				194,
			},
			style = {
				color = {
					255,
					225,
					220,
					190,
				},
				font_size = 16,
				rotation = -90,
				segment_order = {
					1,
				},
				shadow = true,
				size = {
					58,
					15,
				},
				uv = "flip_none",
			},
			type = "text",
			values = {
				mode = "fixed",
				text = "Text",
			},
		},
		{
			callbacks = {
				value = {
					material = {
						field = "pocketables.icon",
						kind = "source",
						options = {
							variant = "simple",
						},
						source = "player_1",
					},
					visible = {
						body = "setup({\
    team_threshold_health_missing = get_mod(\"hud_studio_owo\"):get(\"team_threshold_health_missing\"),\
    team_threshold_ammo_real_low = get_mod(\"hud_studio_owo\"):get(\"team_threshold_ammo_real_low\"),\
    team_number_of_players_ammo_half =  get_mod(\"hud_studio_owo\"):get(\"team_number_of_players_ammo_half\"),\
    team_number_of_players_ammo_real_low =  get_mod(\"hud_studio_owo\"):get(\"team_number_of_players_ammo_real_low\"),\
})\
\
visible = workspace.check_deployable_visibility(sources.player_1)",
						kind = "code",
					},
				},
			},
			id = "deployable_if_team_is_low",
			label = "Deployable (If Team is Low)",
			offset = {
				-128,
				217,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					27,
					27,
				},
			},
			type = "rect",
			update_rate = "data",
			values = {},
		},
		{
			callbacks = {
				value = {
					color = {
						body = "setup({\
    empty_color = { 0, 255, 255, 255 },\
    RecolorStimms = get_mod(\"RecolorStimms\")\
})\
\
color = workspace.get_stim_color(sources.player_1)",
						kind = "code",
					},
					material = {
						field = "stimms.icon",
						kind = "source",
						options = {
							variant = "simple",
						},
						source = "player_1",
					},
					visible = {
						body = "visible = workspace.check_stim_visibility(sources.player_1)",
						kind = "code",
					},
				},
			},
			id = "stimm_icon_appear_if_ally_on_last_wound",
			label = "Stimm Icon (Appear if Ally on Last Wound)",
			offset = {
				-128,
				189,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					27,
					27,
				},
			},
			type = "rect",
			update_rate = "data",
			values = {},
		},
		{
			callbacks = {
				value = {
					text = {
						field = "materials.loot_count",
						kind = "source",
						source = "player_1",
					},
					text2 = {
						field = "materials.scrap_count",
						kind = "source",
						source = "player_1",
					},
					visible = {
						kind = "variable",
						variable = "hotkey_held",
					},
				},
			},
			id = "expeditions_techsalvage_detail",
			label = "Expeditions Tech/Salvage Detail",
			offset = {
				-98,
				166,
			},
			style = {
				align = "bottom_left",
				color = {
					255,
					225,
					220,
					190,
				},
				font_size = 19,
				hide_when = "zero",
				hide_when2 = "zero",
				prefix = " ",
				prefix2 = "",
				segment_order = {
					1,
					2,
				},
				shadow = true,
				size = {
					160,
					22,
				},
				suffix = " ",
			},
			type = "text",
			values = {
				mode = "fixed",
				mode2 = "fixed",
				text = "Text",
				value_mode = "chain",
			},
		},
	},
	offset = {
		-22,
		639,
	},
	opacity = {
		kind = "fixed",
		value = 0.67000000000000004,
	},
	save_name = "owo_player_only_panel",
	scale_anchor = "center",
	screen_anchor = "bottom",
	summary = "Compact player panel appear on change, low value, or hotkey.",
	tags = {
		"player",
		"health",
		"toughness",
		"peril",
		"stamina",
		"ability",
	},
	transition = {
		fade_out = 0.20000000000000001,
	},
	variables = {
		{
			binding = {
				body = "value = workspace.check_if_a_teammate_is_on_their_last_wound()",
				kind = "code",
				value = false,
			},
			id = "teammate_on_last_wound",
			type = "bool",
		},
		{
			binding = {
				cases = {
					{
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "t.held",
										kind = "source",
										source = "keys",
									},
									op = "true",
								},
							},
						},
						value = true,
					},
				},
				kind = "cases",
				value = false,
			},
			id = "hotkey_held",
			type = "bool",
		},
		{
			binding = {
				body = "-- Generated from the Condition Builder.\
local health_1 = sources.player_1.status.health\
local changed_1 = anim.changed(state, \"block_variable_3/case.1_1\", health_1)\
local health_percent_2 = sources.player_1.status.health_percent\
local hotkey_held_3 = vars.hotkey_held\
value = (\
    changed_1\
    or (tonumber(health_percent_2) ~= nil and tonumber(health_percent_2) < 30)\
    or (hotkey_held_3 and hotkey_held_3 ~= 0)\
    or (workspace.player_1_is_holding_heal())\
) and true or false",
				kind = "code",
				value = false,
			},
			id = "show_health_detail",
			type = "bool",
		},
		{
			binding = {
				cases = {
					{
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "effects.unkillable",
										kind = "source",
										source = "player_1",
									},
									op = "true",
								},
							},
						},
						value = true,
					},
				},
				kind = "cases",
				value = false,
			},
			id = "player_is_unkillable",
			type = "bool",
		},
	},
	version = 10,
	visible = {
		conditions = {
			rows = {
				{
					join = "and",
					lhs = {
						field = "state.alive",
						kind = "source",
						source = "player_1",
					},
					op = "true",
					rhs = {
						kind = "fixed",
						value = "false",
					},
				},
			},
		},
		kind = "conditions",
	},
}