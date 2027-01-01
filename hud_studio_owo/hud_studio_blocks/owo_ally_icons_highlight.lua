return {
	design_aspect = 1.7777777777777777,
	design_hud_scale = 0.59999999999999998,
	design_resolution = {
		1920,
		1080,
	},
	grid_cols = 0,
	grid_rows = 0,
	label = "OwO Ally Icons Highlight",
	library_label = "OwO Ally Icons Highlight",
	localizations = {},
	member_id = "owo_ally_icons_highlight",
	mod_version = 20,
	name = "owo_ally_icons_highlight",
	nodes = {
		{
			callbacks = {
				value = {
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
			gamemodes = {
				expedition = true,
			},
			id = "expeditions_salvage_detail",
			label = "Expeditions Salvage Detail",
			offset = {
				-1328,
				286,
			},
			style = {
				color = {
					255,
					225,
					220,
					190,
				},
				font_size = 19,
				hide_when2 = "zero",
				prefix2 = "",
				segment_order = {
					2,
				},
				shadow = true,
				size = {
					160,
					22,
				},
			},
			type = "text",
			values = {
				mode2 = "fixed",
				value_mode = "chain",
			},
		},
		{
			callbacks = {
				value = {
					text = {
						field = "materials.loot_count",
						kind = "source",
						source = "player_1",
					},
					visible = {
						kind = "variable",
						variable = "hotkey_held",
					},
				},
			},
			gamemodes = {
				expedition = true,
			},
			id = "expeditions_tech_detail",
			label = "Expeditions Tech Detail",
			offset = {
				-1328,
				270,
			},
			style = {
				color = {
					255,
					225,
					220,
					190,
				},
				font_size = 19,
				hide_when = "zero",
				prefix = " ",
				segment_order = {
					1,
				},
				shadow = true,
				size = {
					160,
					22,
				},
			},
			type = "text",
			values = {
				mode = "fixed",
				text = "Text",
				value_mode = "chain",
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
					shift = {
						body = "shift = workspace.shift_left_for_both_abilities_and_ammo(vars.has_ability, vars.has_2nd_ability, vars.has_blitz, vars.uses_ammo)",
						kind = "code",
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
			gamemodes = {
				expedition = true,
				meatgrinder = true,
				mission = true,
			},
			id = "pocketable_icon_linger_on_pickup",
			label = "Pocketable Icon (Linger On Pickup)",
			offset = {
				-1358,
				293,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					25,
					25,
				},
				transition = {
					fade_out = 0.20000000000000001,
					linger = 0.5,
				},
			},
			type = "rect",
			update_rate = "data",
			values = {
				material = "sa:",
			},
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
					shift = {
						body = "shift = workspace.shift_left_for_both_abilities_and_ammo(vars.has_ability, vars.has_2nd_ability, vars.has_blitz, vars.uses_ammo)",
						kind = "code",
					},
					visible = {
						body = "visible = workspace.check_stim_visibility(sources.player_1)",
						kind = "code",
					},
				},
			},
			gamemodes = {
				expedition = true,
				meatgrinder = true,
				mission = true,
			},
			id = "stimm_icon_appear_if_ally_on_last_wound",
			label = "Stimm Icon (Appear if Ally on Last Wound)",
			offset = {
				-1357,
				317,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					22,
					20,
				},
				transition = {
					fade_out = 0.20000000000000001,
				},
			},
			type = "rect",
			update_rate = "data",
			values = {
				material = "content/ui/materials/icons/pocketables/hud/small/party_syringe_ability",
			},
		},
		{
			callbacks = {
				value = {
					color = {
						kind = "thresholds",
						thresholds = {
							current = {
								field = "ability.progress_percent_to_next_charge",
								kind = "source",
								source = "player_1",
								value = 0,
							},
							list = {
								{
									color = {
										0,
										255,
										255,
										255,
									},
									pct = 59,
								},
								{
									color = {
										78,
										32,
										227,
										255,
									},
									pct = 80,
								},
								{
									color = {
										255,
										32,
										227,
										255,
									},
									pct = 100,
								},
							},
							max = {
								kind = "fixed",
								value = 100,
							},
							payload = "color",
							scale = "percent",
						},
					},
					opacity = {
						kind = "thresholds",
						thresholds = {
							current = {
								field = "ability.progress_percent_to_next_charge",
								kind = "source",
								source = "player_1",
								value = 0,
							},
							list = {
								{
									number = 0.25,
									pct = 0,
								},
								{
									number = 0.75,
									pct = 80,
								},
								{
									number = 1,
									pct = 100,
								},
								{
									number = 0.5,
									pct = 50,
								},
							},
							max = {
								kind = "fixed",
								value = 100,
							},
							payload = "number",
							scale = "percent",
						},
					},
					shift = {
						body = "shift = workspace.shift_for_2nd_ability_and_ammo(vars.has_2nd_ability, vars.has_blitz, vars.uses_ammo)",
						kind = "code",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "or",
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
										field = "ability.progress_percent_to_max_charges",
										kind = "source",
										source = "player_1",
									},
									op = "false",
								},
								{
									join = "unless",
									lhs = {
										field = "t.held",
										kind = "source",
										source = "keys",
									},
									op = "true",
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			gamemodes = {
				expedition = true,
				meatgrinder = true,
				mission = true,
			},
			id = "ability_icon_not_ready",
			label = "Ability Icon (Not Ready)",
			offset = {
				-1431,
				291,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					40,
					40,
				},
				transition = {
					fade_out = 0.29999999999999999,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/icons/mission_types/mission_type_01",
				opacity = 1,
			},
		},
		{
			callbacks = {
				value = {
					shift = {
						body = "shift = workspace.shift_left_for_both_abilities_and_ammo(vars.has_ability, vars.has_2nd_ability, vars.has_blitz, vars.uses_ammo)",
						kind = "code",
					},
					text = {
						body = "local player_class_id = sources.player_1 and sources.player_1.identity and sources.player_1.identity.id\
-- Show faith if Sister\
if player_class_id == \"dauntless\" then\
    text = math.round_down_with_precision(sources.player_1.ability.resource_pool.resource)\
else\
    text = tostring(math.round_down_with_precision(sources.player_1.ability.progress_percent_to_next_charge))..\"%\"\
end",
						kind = "code",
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
								},
								{
									join = "and",
									lhs = {
										field = "ability.is_equipped",
										kind = "source",
										source = "player_1",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "ability.max_charges",
										kind = "source",
										source = "player_1",
									},
									op = ">",
									rhs = {
										kind = "fixed",
										value = 1,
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
								{
									join = "and",
									lhs = {
										field = "ability.resource_pool.max_resource",
										kind = "source",
										source = "player_1",
									},
									op = ">",
									rhs = {
										kind = "fixed",
										value = 1,
									},
								},
								{
									join = "or",
									lhs = {
										field = "ability.resource_pool.max_resource",
										kind = "source",
										source = "player_1",
									},
									op = ">",
									rhs = {
										kind = "fixed",
										value = 1,
									},
								},
								{
									join = "and",
									lhs = {
										field = "effects.unkillable",
										kind = "source",
										source = "player_1",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "ability.resource_pool.resource",
										kind = "source",
										source = "player_1",
									},
									op = "decreased",
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			gamemodes = {
				expedition = true,
				meatgrinder = true,
				mission = true,
			},
			id = "ability_chargefaith_detail_and_unkillable_drain",
			label = "Ability Charge/Faith Detail and Unkillable Drain",
			offset = {
				-1387,
				318,
			},
			style = {
				color = {
					255,
					32,
					227,
					255,
				},
				font_size = 16,
				segment_order = {
					1,
					2,
				},
				shadow = true,
				size = {
					160,
					22,
				},
			},
			type = "text",
			values = {
				mode = "fixed",
				text = "Text",
				text2 = "%",
			},
		},
		{
			callbacks = {
				value = {
					segment_visible = {
						kind = "fixed",
					},
					segment_visible3 = {
						kind = "fixed",
					},
					shift = {
						body = "shift = workspace.shift_left_for_both_abilities_and_ammo(vars.has_ability, vars.has_2nd_ability, vars.has_blitz, vars.uses_ammo)",
						kind = "code",
					},
					text = {
						field = "ability.secondary.charges",
						kind = "source",
						source = "player_1",
					},
					text3 = {
						field = "ability.secondary.max_charges",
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
								},
								{
									join = "and",
									lhs = {
										field = "ability.secondary.is_equipped",
										kind = "source",
										source = "player_1",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "ability.secondary.max_charges",
										kind = "source",
										source = "player_1",
									},
									op = ">",
									rhs = {
										kind = "fixed",
										value = 1,
									},
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			gamemodes = {
				expedition = true,
				meatgrinder = true,
				mission = true,
			},
			id = "2nd_ability_count_detail",
			label = "2nd Ability Count Detail",
			offset = {
				-1390,
				305,
			},
			style = {
				align = "top_center",
				backing_color = {
					0,
					0,
					0,
					0,
				},
				color = {
					255,
					248,
					255,
					15,
				},
				font_size = 17,
				prefix3 = "/",
				segment_order = {
					1,
					3,
				},
				shadow = true,
				size = {
					33,
					20,
				},
			},
			type = "text",
			values = {
				mode = "fixed",
				mode3 = "fixed",
				text = "Text",
				value_mode = "chain",
			},
		},
		{
			callbacks = {
				value = {
					segment_visible = {
						kind = "fixed",
					},
					segment_visible3 = {
						kind = "fixed",
					},
					shift = {
						body = "shift = workspace.shift_left_for_both_abilities_and_ammo(vars.has_ability, vars.has_2nd_ability, vars.has_blitz, vars.uses_ammo)",
						kind = "code",
					},
					text = {
						field = "ability.charges",
						kind = "source",
						source = "player_1",
					},
					text3 = {
						field = "ability.max_charges",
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
								},
								{
									join = "and",
									lhs = {
										field = "ability.is_equipped",
										kind = "source",
										source = "player_1",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "ability.max_charges",
										kind = "source",
										source = "player_1",
									},
									op = ">",
									rhs = {
										kind = "fixed",
										value = 1,
									},
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			gamemodes = {
				expedition = true,
				meatgrinder = true,
				mission = true,
			},
			id = "ability_count_detail",
			label = "Ability Count Detail",
			offset = {
				-1391,
				292,
			},
			style = {
				align = "top_center",
				backing_color = {
					0,
					0,
					0,
					0,
				},
				color = {
					255,
					32,
					227,
					255,
				},
				font_size = 17,
				prefix3 = "/",
				segment_order = {
					1,
					3,
				},
				shadow = true,
				size = {
					33,
					20,
				},
			},
			type = "text",
			values = {
				mode = "fixed",
				mode3 = "fixed",
				text = "Text",
				value_mode = "chain",
			},
		},
		{
			callbacks = {
				value = {
					color = {
						kind = "fixed",
					},
					material = {
						field = "ability.icon",
						kind = "source",
						source = "player_1",
					},
					opacity = {
						kind = "thresholds",
						thresholds = {
							current = {
								field = "ability.progress_percent_to_next_charge",
								kind = "source",
								source = "player_1",
								value = 0,
							},
							list = {
								{
									number = 0.25,
									pct = 0,
								},
								{
									number = 0.5,
									pct = 50,
								},
								{
									number = 0.75,
									pct = 80,
								},
								{
									number = 1,
									pct = 100,
								},
							},
							max = {
								kind = "fixed",
								value = 100,
							},
							payload = "number",
							scale = "percent",
						},
					},
					shift = {
						body = "shift = workspace.shift_for_2nd_ability_and_ammo(vars.has_2nd_ability, vars.has_blitz, vars.uses_ammo)",
						kind = "code",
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
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			gamemodes = {
				expedition = true,
				meatgrinder = true,
				mission = true,
			},
			id = "ability_detail",
			label = "Ability Detail",
			offset = {
				-1433,
				293,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					45,
					45,
				},
				transition = {
					fade_out = 0.20000000000000001,
					linger = 0.10000000000000001,
				},
			},
			type = "rect",
			values = {},
		},
		{
			callbacks = {
				value = {
					color = {
						kind = "fixed",
					},
					material = {
						field = "ability.secondary.icon",
						kind = "source",
						source = "player_1",
					},
					shift = {
						body = "if vars.shift_left_if_empty_space and not vars.uses_ammo then\
    shift = {-35, 0}\
end",
						kind = "code",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "or",
									lhs = {
										field = "ability.secondary.is_equipped",
										kind = "source",
										source = "player_1",
									},
									op = "true",
									rhs = {
										kind = "fixed",
										value = "psyker",
									},
								},
								{
									join = "and",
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
			gamemodes = {
				expedition = true,
				meatgrinder = true,
				mission = true,
			},
			id = "2nd_ability_detail",
			label = "2nd Ability Detail",
			offset = {
				-1465,
				293,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					45,
					45,
				},
				transition = {
					fade_out = 0.20000000000000001,
				},
			},
			type = "rect",
			values = {
				material = "sa:",
			},
		},
		{
			callbacks = {
				value = {
					text = {
						field = "blitz.count",
						kind = "source",
						source = "player_1",
					},
					text2 = {
						kind = "fixed",
					},
					text3 = {
						field = "blitz.max_count",
						kind = "source",
						source = "player_1",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "or",
									lhs = {
										field = "blitz.uses_charges",
										kind = "source",
										source = "player_1",
										value = "uses",
									},
									op = "true",
								},
								{
									join = "and",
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
			gamemodes = {
				expedition = true,
				meatgrinder = true,
				mission = true,
			},
			id = "blitz_detail_text",
			label = "Blitz Detail Text",
			offset = {
				-1457,
				319,
			},
			style = {
				align = "top_center",
				color = {
					255,
					237,
					255,
					15,
				},
				font_size = 15,
				shadow = true,
				size = {
					25,
					15,
				},
			},
			type = "text",
			values = {
				mode = "fixed",
				mode2 = "fixed",
				mode3 = "fixed",
				text = "Text",
				text2 = "/",
				value_mode = "chain",
			},
		},
		{
			callbacks = {
				value = {
					color = {
						body = "setup({\
    color_empty = {255, 172, 40 , 40},\
    color_low = {255, 255, 188, 49},\
    color_full_blitz = {255, 248, 255, 15}\
})\
if not (sources.player_1 and sources.player_1.blitz) then return nil end\
if sources.player_1.blitz.uses_charges then\
    local blitz_count_percent = sources.player_1.blitz.count_percent\
    if blitz_count_percent < 1 then\
        color = state.color_empty\
    elseif blitz_count_percent < 25 then\
        color = state.color_low\
    else\
        color = state.color_full_blitz\
    end\
else\
    color = state.color_full_blitz\
end",
						kind = "code",
					},
					material = {
						body = "local blitz_rechargable = sources.player_1 and sources.player_1.blitz and sources.player_1.blitz.is_refilling\
local player_is_psyker = sources.player_1 and sources.player_1.identity and (sources.player_1.identity.id == \"psyker\")\
\
if blitz_rechargable then\
    -- Lightning Bolt\
    material = \"content/ui/materials/icons/presets/preset_11\"\
elseif player_is_psyker then\
    -- Specific Psyker Blitz Icon\
    if sources.player_1 and sources.player_1.blitz then\
        material = \"content/ui/materials/icons/throwables/hud/\"..sources.player_1.blitz.id\
    end\
else\
    -- Grenade\
    material = \"content/ui/materials/hud/interactions/icons/grenade\"\
end\
",
						kind = "code",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "blitz.uses_charges",
										kind = "source",
										source = "player_1",
										value = "uses",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "blitz.count",
										kind = "source",
										source = "player_1",
									},
									op = "<",
									rhs = {
										kind = "fixed",
										value = 2,
									},
								},
								{
									join = "and",
									lhs = {
										field = "blitz.count",
										kind = "source",
										source = "player_1",
									},
									op = "changed",
								},
								{
									join = "or",
									lhs = {
										field = "blitz.uses_charges",
										kind = "source",
										source = "player_1",
										value = "uses",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										kind = "variable",
										variable = "hotkey_held",
									},
									op = "true",
								},
								{
									join = "or",
									lhs = {
										field = "identity.id",
										kind = "source",
										source = "player_1",
									},
									op = "==",
									rhs = {
										kind = "fixed",
										value = "psyker",
									},
								},
								{
									join = "and",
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
			gamemodes = {
				expedition = true,
				meatgrinder = true,
				mission = true,
			},
			id = "blitz_icon_changed_and__2",
			label = "Blitz Icon (Changed and < 2)",
			offset = {
				-1461,
				290,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					33,
					33,
				},
				transition = {
					fade_out = 0.20000000000000001,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/hud/interactions/icons/grenade",
			},
		},
		{
			callbacks = {
				value = {
					text = {
						field = "equipment.ammo_reserve_percent",
						kind = "source",
						source = "player_1",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "equipment.ranged_uses_ammo",
										kind = "source",
										source = "player_1",
									},
									op = "true",
								},
								{
									join = "and",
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
			gamemodes = {
				expedition = true,
				meatgrinder = true,
				mission = true,
			},
			id = "ammo_detail",
			label = "Ammo Detail",
			offset = {
				-1501,
				314,
			},
			style = {
				align = "top_center",
				color = {
					255,
					255,
					255,
					255,
				},
				font_size = 21,
				shadow = true,
				size = {
					40,
					20,
				},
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
							current = {
								field = "equipment.ammo_reserve_percent",
								kind = "source",
								source = "player_1",
								value = 0,
							},
							list = {
								{
									color = {
										255,
										255,
										8,
										8,
									},
									pct = 1,
								},
								{
									color = {
										255,
										144,
										0,
										0,
									},
									pct = 0,
								},
								{
									color = {
										255,
										255,
										188,
										49,
									},
									pct = 25,
								},
								{
									color = {
										255,
										255,
										255,
										255,
									},
									pct = 50,
								},
								{
									color = {
										255,
										216,
										255,
										186,
									},
									pct = 85,
								},
							},
							max = {
								kind = "fixed",
								value = 100,
							},
							payload = "color",
							scale = "percent",
						},
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "equipment.ranged_uses_ammo",
										kind = "source",
										source = "player_1",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										kind = "variable",
										variable = "hotkey_held",
									},
									op = "true",
								},
								{
									join = "or",
									lhs = {
										field = "equipment.ranged_uses_ammo",
										kind = "source",
										source = "player_1",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "equipment.ammo_reserve_percent",
										kind = "source",
										source = "player_1",
									},
									op = "<",
									rhs = {
										kind = "fixed",
										value = 34,
									},
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			gamemodes = {
				expedition = true,
				meatgrinder = true,
				mission = true,
			},
			id = "ammo_icon_reserve__34",
			label = "Ammo Icon (Reserve < 34%)",
			offset = {
				-1502,
				282,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					45,
					45,
				},
				transition = {
					fade_out = 0.20000000000000001,
					linger = 0.10000000000000001,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/hud/communication_wheel/icons/ammo",
			},
		},
		{
			callbacks = {
				value = {
					color = {
						kind = "thresholds",
						thresholds = {
							current = {
								field = "status.toughness_percent",
								kind = "source",
								source = "player_1",
								value = 0,
							},
							list = {
								{
									color = {
										255,
										144,
										0,
										0,
									},
									pct = 0,
								},
								{
									color = {
										17,
										120,
										220,
										255,
									},
									pct = 1,
								},
								{
									color = {
										30,
										120,
										220,
										255,
									},
									pct = 5,
								},
								{
									color = {
										70,
										120,
										220,
										255,
									},
									pct = 15,
								},
								{
									color = {
										126,
										120,
										220,
										255,
									},
									pct = 25,
								},
								{
									color = {
										202,
										120,
										220,
										255,
									},
									pct = 50,
								},
								{
									color = {
										255,
										120,
										220,
										255,
									},
									pct = 75,
								},
								{
									color = {
										255,
										248,
										255,
										15,
									},
									pct = 101,
								},
							},
							max = {
								kind = "fixed",
								value = 100,
							},
							payload = "color",
							scale = "percent",
						},
					},
					material = {
						body = "if sources.player_1 and sources.player_1.status and sources.player_1.status.toughness_broken then\
    material = \"content/ui/materials/icons/circumstances/havoc/havoc_mutator_rotten_armor\"\
else\
    material = \"content/ui/materials/hud/interactions/icons/void_shield\"\
end",
						kind = "code",
					},
					opacity = {
						kind = "fixed",
					},
					shift = {
						body = "-- Toughness broken icon starts a bit higher, so to be centered, move it down a smidge\
local toughness_broken_1 = sources.player_1.status.toughness_broken\
if (toughness_broken_1 and toughness_broken_1 ~= 0) then\
    shift = {0, 5}\
end",
						kind = "code",
					},
					visible = {
						kind = "variable",
						variable = "show_toughness_icon",
					},
				},
			},
			gamemodes = {
				expedition = true,
				meatgrinder = true,
				mission = true,
			},
			id = "toughness_icon",
			label = "Toughness Icon",
			offset = {
				-1614,
				267,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					67,
					67,
				},
				transition = {
					fade_out = 0.20000000000000001,
					linger = 0.5,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/hud/interactions/icons/void_shield",
			},
		},
		{
			callbacks = {
				value = {
					shift = {
						kind = "fixed",
					},
					visible = {
						kind = "variable",
						variable = "player_toughness_regen_is_blocked",
					},
				},
			},
			id = "toughness_regen_blocked_icon",
			label = "Toughness Regen Blocked Icon",
			offset = {
				-1606,
				271,
			},
			style = {
				color = {
					255,
					251,
					147,
					0,
				},
				size = {
					55,
					55,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/icons/item_types/scars",
			},
		},
		{
			callbacks = {
				value = {
					color = {
						kind = "thresholds",
						thresholds = {
							current = {
								field = "state.disabled",
								kind = "source",
								source = "player_1",
								value = false,
							},
							list = {
								{
									color = {
										138,
										137,
										75,
										101,
									},
									pct = 0,
								},
								{
									color = {
										255,
										255,
										139,
										188,
									},
									pct = 0,
								},
								{
									color = {
										255,
										255,
										139,
										188,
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
					current = {
						field = "status.health_percent",
						kind = "source",
						source = "player_1",
					},
					max = {
						kind = "fixed",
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
			gamemodes = {
				expedition = true,
				meatgrinder = true,
				mission = true,
			},
			id = "health_detail_bar",
			label = "Health Detail Bar",
			offset = {
				-1492,
				275,
			},
			style = {
				color = {
					255,
					221,
					120,
					255,
				},
				size = {
					158,
					15,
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
						kind = "fixed",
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
			gamemodes = {
				expedition = true,
				meatgrinder = true,
				mission = true,
			},
			id = "gilded_health_detail_bar",
			label = "Gilded Health Detail Bar",
			offset = {
				-1492,
				275,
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
				size = {
					158,
					7,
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
			gamemodes = {
				expedition = true,
				meatgrinder = true,
				mission = true,
			},
			id = "corruption_detail_bar_2",
			label = "Corruption Detail Bar",
			offset = {
				-1492,
				275,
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
				orientation = "right_left",
				size = {
					158,
					15,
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
			gamemodes = {
				expedition = true,
				meatgrinder = true,
				mission = true,
			},
			id = "health_detail_text",
			label = "Health Detail Text",
			offset = {
				-1488,
				271,
			},
			style = {
				decimals = 1,
				decimals3 = 1,
				font_size = 20,
				shadow = true,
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
					color = {
						kind = "fixed",
					},
					opacity = {
						kind = "fixed",
					},
					visible = {
						body = "-- Buffs is player only\
-- I don't even know if this is the correct buff name for Miraculous Resilience.\
if sources.player_1.buffs and sources.player_1.buffs.id then\
    echo(sources.player_1.buffs.id)\
    visible = (\
        (sources.player_1.buffs.id == \"dauntless_passive_resist_death_effect\")\
        and (sources.player_1.buffs.is_active and sources.player_1.buffs.is_active ~= 0)\
    ) and true or false\
end",
						kind = "code",
					},
				},
			},
			gamemodes = {
				expedition = true,
				meatgrinder = true,
				mission = true,
			},
			id = "do_not_use_swan_song_miraculous_resilience",
			label = "[DO NOT USE] Swan Song (Miraculous Resilience)",
			offset = {
				-1562,
				274,
			},
			style = {
				color = {
					255,
					250,
					255,
					78,
				},
				size = {
					70,
					60,
				},
				visible = false,
			},
			type = "rect",
			values = {
				material = "content/ui/materials/hud/icons/faith",
			},
		},
		{
			callbacks = {
				value = {
					color = {
						body = "if not (sources and sources.player_1 and sources.player_1.state) then\
    return nil\
end\
\
-- Steps for alive players\
if sources.player_1.state.alive then\
    local current_health_percent = sources.player_1.status and sources.player_1.status.health_percent\
    -- Healthy [100-76]: Soft Green\
    if current_health_percent > 75  then\
        color = { 255, 153, 255, 137 }\
    -- Healthy ish [75-51]: Yellowish Green\
    elseif current_health_percent > 50 then\
        color = { 255, 188, 255, 137 }\
    -- Hurt [50-26]: Yellow\
    elseif current_health_percent > 25 then\
        color = { 255, 241, 255, 137 }\
    -- Badly Wounded [25-16]: Orange\
    elseif current_health_percent > 15 then\
        color = { 255, 252, 184, 88 }\
    -- down bad fr fr [15-0] Red\
    else \
        color = { 255, 255, 137, 137 }\
    end\
-- Faded out red if dead\
else\
    color = { 50, 255, 137, 137 }\
end\
",
						kind = "code",
					},
					opacity = {
						kind = "thresholds",
						thresholds = {
							current = {
								field = "state.downed",
								kind = "source",
								source = "player_1",
								value = false,
							},
							list = {
								{
									number = 0.33000000000000002,
									pct = 0,
								},
								{
									number = 1,
									pct = 0,
								},
							},
							max = {
								kind = "fixed",
								value = 100,
							},
							payload = "number",
							scale = "boolean",
						},
					},
					visible = {
						kind = "variable",
						variable = "show_health_icon",
					},
				},
			},
			gamemodes = {
				expedition = true,
				meatgrinder = true,
				mission = true,
			},
			id = "health_icon",
			label = "Health Icon",
			offset = {
				-1565,
				253,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					75,
					100,
				},
				transition = {
					fade_out = 0.20000000000000001,
					linger = 0.5,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/hud/interactions/icons/pocketable_medkit",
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
				-1561,
				272,
			},
			style = {
				color = {
					255,
					251,
					147,
					0,
				},
				size = {
					69,
					69,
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
					color = {
						kind = "fixed",
					},
					material = {
						kind = "fixed",
					},
					shift = {
						kind = "fixed",
					},
					size = {
						kind = "fixed",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										kind = "variable",
										variable = "use_needs_help_owo",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "state.requires_help",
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
			id = "needs_help_shadow_enable_in_variables",
			label = "Needs Help Shadow (Enable in Variables)",
			offset = {
				-1565,
				269,
			},
			style = {
				color = {
					147,
					0,
					0,
					0,
				},
				size = {
					75,
					75,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/textures/frames/horde/circle_frame_horde_mask",
			},
		},
		{
			callbacks = {
				value = {
					color = {
						body = "setup({\
    needs_help_color = {\
        danger = {255, 255, 57, 57},\
        corrupting = {211, 137, 56, 199},\
        -- Black is too hard to see on a... black background\
        dark_fade = {211, 188, 188, 188},\
        light_fade = {211, 255, 255, 255},\
    },\
    needs_help_icon_to_color = {\
        grabbed = \"light_fade\",\
        consumed = \"corrupting\",\
        mutant_charged = \"light_fade\",\
        netted = \"danger\",\
        warp_grabbed = \"danger\",\
        hogtied = \"dark_fade\",\
        being_revived = \"light_fade\",\
    },\
})\
\
color = state.needs_help_color[state.needs_help_icon_to_color[vars.current_player_state]]\
",
						kind = "code",
					},
					material = {
						body = "setup({\
    needs_help_icon = {\
        grabbed = \"content/ui/materials/icons/weapons/actions/melee_hand\",\
        consumed = \"content/ui/materials/icons/circumstances/nurgle_manifestation_01\",\
        mutant_charged = \"content/ui/materials/icons/weapons/actions/melee_hand\",\
        netted = \"content/ui/materials/icons/weapons/actions/smiter\", -- Smiter is a melee boom that looks like a net, kinda...\
        pounced = \"content/ui/materials/icons/circumstances/hunting_grounds_01\",\
        warp_grabbed = \"content/ui/materials/icons/difficulty/flat/difficulty_skull_auric\",\
        hogtied = \"content/ui/materials/icons/difficulty/flat/difficulty_skull_uprising\",\
        being_revived = \"content/ui/materials/hud/interactions/icons/help\",\
        default = \"content/ui/materials/icons/player_states/incapacitated\",\
    }\
})\
\
material = state.needs_help_icon[vars.current_player_state] or state.needs_help_icon.default",
						kind = "code",
					},
					shift = {
						body = "setup({\
    needs_help_shift = {\
        icon_is_bigger_so_make_smaller = {15, 11},\
    },\
    needs_help_icon_to_shift = {\
        grabbed = \"icon_is_bigger_so_make_smaller\", -- melee_hand\
        consumed = \"icon_is_bigger_so_make_smaller\", -- nurgle corruption\
        mutant_charged = \"icon_is_bigger_so_make_smaller\", -- melee_hand\
        netted = \"icon_is_bigger_so_make_smaller\", -- smiter\
        -- Difficulty skulls are already small\
        --warp_grabbed = \"\",\
        --hogtied = \"\",\
        -- Hand is already small\
        --being_revived = \"icon_is_bigger_so_make_smaller\", -- help hand\
    },\
})\
\
local shift_amount = state.needs_help_icon_to_shift[vars.current_player_state]\
if shift_amount then\
    shift = state.needs_help_shift[shift_amount]\
end",
						kind = "code",
					},
					size = {
						body = "setup({\
    needs_help_new_size = {\
        icon_is_bigger_so_make_smaller = {45, 45},\
    },\
    needs_help_icon_to_shift = {\
        grabbed = \"icon_is_bigger_so_make_smaller\", -- melee_hand\
        consumed = \"icon_is_bigger_so_make_smaller\", -- nurgle corruption\
        mutant_charged = \"icon_is_bigger_so_make_smaller\", -- melee_hand\
        netted = \"icon_is_bigger_so_make_smaller\", -- smiter\
        -- Difficulty skulls are already small\
        --warp_grabbed = \"\",\
        --hogtied = \"\",\
        -- Help is already small\
        --being_revived = \"icon_is_bigger_so_make_smaller\", -- help hand\
    },\
})\
\
local shift_key = state.needs_help_icon_to_shift[vars.current_player_state]\
if shift_key then\
    size = state.needs_help_new_size[shift_key]\
end",
						kind = "code",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										kind = "variable",
										variable = "use_needs_help_owo",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "state.requires_help",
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
			id = "needs_help_enable_in_variables_if_not_using_bdi",
			label = "Needs Help (Enable in Variables if not using BDI)",
			offset = {
				-1565,
				269,
			},
			style = {
				color = {
					255,
					244,
					0,
					0,
				},
				size = {
					75,
					75,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/icons/weapons/actions/smiter",
			},
		},
		{
			callbacks = {
				value = {
					visible = {
						kind = "variable",
						variable = "player_is_on_last_wound",
					},
				},
			},
			gamemodes = {
				expedition = true,
				meatgrinder = true,
				mission = true,
			},
			id = "last_wound",
			label = "Last Wound",
			offset = {
				-1552,
				272,
			},
			style = {
				color = {
					255,
					137,
					56,
					199,
				},
				size = {
					50,
					50,
				},
				transition = {
					fade_out = 0.20000000000000001,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/icons/presets/preset_01",
				uv = "flip_none",
			},
		},
		{
			callbacks = {
				value = {
					material = {
						field = "equipment.icon",
						kind = "source",
						options = {
							weapon = "ranged",
						},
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
								},
								{
									join = "and",
									lhs = {
										kind = "variable",
										variable = "show_hub_plate",
									},
									op = "true",
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			gamemodes = {
				mourningstar = true,
			},
			id = "secondaryranged_weapon_detail_hub",
			label = "Secondary/Ranged Weapon Detail (Hub)",
			offset = {
				-1425,
				323,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					117,
					50,
				},
			},
			type = "rect",
			values = {},
		},
		{
			callbacks = {
				value = {
					material = {
						field = "equipment.icon",
						kind = "source",
						options = {
							weapon = "melee",
						},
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
								},
								{
									join = "and",
									lhs = {
										kind = "variable",
										variable = "show_hub_plate",
									},
									op = "true",
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			gamemodes = {
				mourningstar = true,
			},
			id = "primarymelee_weapon_detail_hub_copy",
			label = "Primary/Melee Weapon Detail (Hub)",
			offset = {
				-1388,
				279,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					117,
					50,
				},
			},
			type = "rect",
			values = {},
		},
		{
			callbacks = {
				value = {
					color = {
						kind = "fixed",
					},
					material = {
						field = "ability.icon",
						kind = "source",
						source = "player_1",
					},
					opacity = {
						kind = "thresholds",
						thresholds = {
							current = {
								field = "ability.progress_percent_to_next_charge",
								kind = "source",
								source = "player_1",
								value = 0,
							},
							list = {
								{
									number = 0.25,
									pct = 0,
								},
								{
									number = 0.5,
									pct = 50,
								},
								{
									number = 0.75,
									pct = 80,
								},
								{
									number = 1,
									pct = 100,
								},
							},
							max = {
								kind = "fixed",
								value = 100,
							},
							payload = "number",
							scale = "percent",
						},
					},
					shift = {
						kind = "fixed",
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
								},
								{
									join = "and",
									lhs = {
										kind = "variable",
										variable = "show_hub_plate",
									},
									op = "true",
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			gamemodes = {
				mourningstar = true,
			},
			id = "ability_detail_hub",
			label = "Ability Detail (Hub)",
			offset = {
				-1431,
				278,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					45,
					45,
				},
			},
			type = "rect",
			values = {},
		},
		{
			callbacks = {
				value = {
					material = {
						field = "ability.secondary.icon",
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
								},
								{
									join = "and",
									lhs = {
										kind = "variable",
										variable = "show_hub_plate",
									},
									op = "true",
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			gamemodes = {
				mourningstar = true,
			},
			id = "2nd_ability_icon_detail_hub",
			label = "2nd Ability Icon Detail (Hub)",
			offset = {
				-1463,
				319,
			},
			style = {
				color = {
					255,
					248,
					255,
					15,
				},
				size = {
					45,
					45,
				},
			},
			type = "rect",
			values = {},
		},
		{
			callbacks = {
				value = {
					material = {
						field = "blitz.icon",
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
								},
								{
									join = "and",
									lhs = {
										kind = "variable",
										variable = "show_hub_plate",
									},
									op = "true",
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			gamemodes = {
				mourningstar = true,
			},
			id = "blitz_icon_detail_hub_copy",
			label = "Blitz Icon Detail (Hub)",
			offset = {
				-1455,
				327,
			},
			style = {
				color = {
					255,
					248,
					255,
					15,
				},
				size = {
					45,
					45,
				},
			},
			type = "rect",
			values = {},
		},
		{
			callbacks = {
				value = {
					material = {
						field = "profile.portrait",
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
										variable = "show_hub_plate",
									},
									op = "true",
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			gamemodes = {
				mourningstar = true,
			},
			id = "portrait_icon_hub",
			label = "Portrait Icon (Hub)",
			offset = {
				-1559,
				273,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					95,
					100,
				},
			},
			type = "rect",
			values = {},
		},
		{
			callbacks = {
				value = {
					material = {
						field = "profile.insignia",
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
								},
								{
									join = "and",
									lhs = {
										kind = "variable",
										variable = "show_hub_plate",
									},
									op = "true",
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			gamemodes = {
				mourningstar = true,
			},
			id = "insignia_detail_hub",
			label = "Insignia Detail (Hub)",
			offset = {
				-1608,
				283,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					45,
					85,
				},
			},
			type = "rect",
			values = {
				material = "sa:",
			},
		},
		{
			callbacks = {
				value = {
					color = {
						field = "identity.slot_color",
						kind = "source",
						source = "player_1",
					},
					segment_visible2 = {
						body = "if gamemode == \"hub\" then return true end",
						kind = "code",
					},
					text = {
						field = "identity.text_icon",
						kind = "source",
						source = "player_1",
					},
					text2 = {
						field = "profile.havoc_rank",
						kind = "source",
						source = "player_1",
					},
					text3 = {
						field = "profile.name",
						kind = "source",
						source = "player_1",
					},
					text5 = {
						field = "profile.total_level",
						kind = "source",
						source = "player_1",
					},
					visible = {
						body = "if gamemode == \"hub\" then\
    -- Always shown in hub\
    visible = vars.show_hub_plate and vars.show_hub_plate ~= 0\
else\
    local show_health_detail_11 = vars.show_health_detail\
    local requires_help_4 = sources.player_1.state.requires_help\
    local last_wound = vars.player_is_on_last_wound\
    local toughness_regen_blocked_69 = vars.player_toughness_regen_is_blocked\
    local changed_2 = anim.changed(state, \"player_name_2_visible_2\", health_percent_2)\
    local corruption_percent_3 = sources.player_1.status.corruption_percent\
    visible = (\
        -- Show health detail covers: Hotkey, or player holding heal\
        (show_health_detail_11 and show_health_detail_11 ~= 0)\
        or (requires_help_4 and requires_help_4 ~= 0)\
        or (last_wound and last_wound ~= 0)\
        -- Toughness regen blocked. Good to know specifically who since the icon is rough.\
        or (toughness_regen_blocked_69 and toughness_regen_blocked_69 ~= 0)\
        -- More specific than just when there's health. Specifically when changed below 50% corruption\
        or (changed_2\
            and (tonumber(corruption_percent_3) ~= nil and tonumber(corruption_percent_3) >= 50)\
        )\
    ) and true or false\
end",
						kind = "code",
					},
				},
			},
			id = "player_name_2",
			label = "Player Name",
			offset = {
				-1603,
				249,
			},
			style = {
				hide_when2 = "zero",
				prefix2 = "  ",
				prefix5 = "  ",
				segment_order = {
					1,
					3,
					5,
					2,
				},
				segment_size = 150,
				shadow = true,
				size = {
					500,
					25,
				},
			},
			type = "text",
			values = {
				mode = "fixed",
				mode2 = "fixed",
				mode3 = "fixed",
				mode5 = "fixed",
				value_mode = "chain",
			},
		},
		{
			callbacks = {
				value = {
					text = {
						field = "profile.account_name",
						kind = "source",
						source = "player_1",
					},
					text2 = {
						field = "profile.platform_icon",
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
								},
								{
									join = "and",
									lhs = {
										kind = "variable",
										variable = "show_hub_plate",
									},
									op = "true",
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			id = "player_account_name_detail_2",
			label = "Player Account Name Detail",
			offset = {
				-1570,
				233,
			},
			style = {
				align = "top_left",
				color = {
					255,
					225,
					220,
					190,
				},
				font_size = 16,
				segment_order = {
					2,
					3,
					1,
				},
				shadow = true,
				size = {
					500,
					15,
				},
			},
			type = "text",
			values = {
				mode = "fixed",
				mode2 = "fixed",
				text = "Text",
				text3 = " ",
				value_mode = "chain",
			},
		},
	},
	offset = {
		45,
		-30,
	},
	opacity = {
		kind = "fixed",
		value = 0.80000000000000004,
	},
	rate_cap = "data",
	save_name = "owo_ally_icons_highlight",
	scale_anchor = "origin",
	screen_anchor = "left",
	summary = "Contextual Icons indicating imminent danger and available equipment",
	tags = {
		"ally",
		"team",
	},
	transition = {
		fade_out = 0.25,
	},
	variables = {
		{
			binding = {
				kind = "fixed",
				value = "false",
			},
			exposed = true,
			id = "use_needs_help_owo",
			options = {
				"true",
				"false",
			},
			type = "enum",
		},
		{
			binding = {
				kind = "fixed",
				value = "true",
			},
			exposed = true,
			id = "shift_left_if_empty_space",
			options = {
				"true",
				"false",
			},
			type = "enum",
		},
		{
			binding = {
				kind = "fixed",
				value = true,
			},
			exposed = true,
			id = "show_hub_plate",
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
				cases = {
					{
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "ability.is_equipped",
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
			id = "has_ability",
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
										field = "ability.secondary.is_equipped",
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
			id = "has_2nd_ability",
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
										field = "blitz.is_ready",
										kind = "source",
										source = "player_1",
									},
									op = "true",
								},
								{
									join = "or",
									lhs = {
										field = "blitz.count",
										kind = "source",
										source = "player_1",
									},
									op = "==",
									rhs = {
										kind = "fixed",
										value = 0,
									},
								},
							},
						},
						value = true,
					},
				},
				kind = "cases",
				value = false,
			},
			id = "has_blitz",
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
										field = "equipment.ranged_uses_ammo",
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
			id = "uses_ammo",
			type = "bool",
		},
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
				body = "setup({\
    ally_icon_show_low_health = get_mod(\"hud_studio_owo\"):get(\"ally_icon_show_low_health\") or 100,\
})\
\
-- Generated from the Condition Builder.\
local held_1 = sources.keys.t.held\
local health_percent_2 = sources.player_1.status.health_percent\
local changed_2 = anim.changed(state, \"health_icon_visible_2\", health_percent_2)\
local requires_help_3 = sources.player_1.state.requires_help\
local health_4 = sources.player_1.status.health\
local wounds_5 = sources.player_1.status.wounds\
value = (\
    (held_1 and held_1 ~= 0)\
    or changed_2\
    or (requires_help_3 and requires_help_3 ~= 0 and (not sources.player_1.state.hogtied))\
    or (tonumber(health_4) ~= nil and tonumber(health_4) < state.ally_icon_show_low_health)\
    or (tonumber(wounds_5) == 1)\
    or (workspace.player_1_is_holding_heal())\
) and true or false",
				kind = "code",
				value = false,
			},
			id = "show_health_icon",
			type = "bool",
		},
		{
			binding = {
				body = "-- Generated from the Condition Builder.\
local held_1 = sources.keys.t.held\
local downed_2 = sources.player_1.state.downed\
value = (\
    (held_1 and held_1 ~= 0)\
    or (downed_2 and downed_2 ~= 0)\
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
										field = "status.wounds",
										kind = "source",
										source = "player_1",
									},
									op = "==",
									rhs = {
										kind = "fixed",
										value = 1,
									},
								},
							},
						},
						value = true,
					},
				},
				kind = "cases",
				value = false,
			},
			id = "player_is_on_last_wound",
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
		{
			binding = {
				cases = {
					{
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
						value = true,
					},
				},
				kind = "cases",
				value = false,
			},
			id = "player_toughness_regen_is_blocked",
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
										kind = "variable",
										variable = "hotkey_held",
									},
									op = "true",
								},
								{
									join = "or",
									lhs = {
										field = "status.toughness_broken",
										kind = "source",
										source = "player_1",
									},
									op = "true",
								},
								{
									join = "or",
									lhs = {
										kind = "variable",
										variable = "player_toughness_regen_is_blocked",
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
			id = "show_toughness_icon",
			type = "bool",
		},
		{
			binding = {
				body = "value = workspace.get_given_player_state_as_string(sources.player_1)",
				kind = "code",
				value = "",
			},
			id = "current_player_state",
			type = "text",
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
				},
				{
					join = "and",
					lhs = {
						field = "state.bot",
						kind = "source",
						source = "player_1",
					},
					op = "false",
				},
			},
		},
		kind = "conditions",
	},
}