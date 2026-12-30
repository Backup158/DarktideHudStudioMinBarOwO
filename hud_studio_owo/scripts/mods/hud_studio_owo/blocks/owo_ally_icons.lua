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
	label = "OwO Ally Icons",
	library_label = "OwO Ally Icons",
	localizations = {},
	member_id = "owo_ally_icons_2",
	mod_version = 8,
	name = "owo_ally_icons",
	nodes = {
		{
			callbacks = {
				value = {
					material = {
						field = "pocketables.icon",
						kind = "source",
						options = {
							variant = "simple",
						},
						source = "player_2",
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
			id = "pocketable_icon_linger_on_pickup",
			label = "Pocketable Icon (Linger On Pickup)",
			offset = {
				-1451,
				304,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					30,
					30,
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
						source = "player_2",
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
				-1418,
				304,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					30,
					30,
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
						kind = "fixed",
					},
					material = {
						field = "ability.icon",
						kind = "source",
						source = "player_2",
					},
					opacity = {
						kind = "thresholds",
						thresholds = {
							current = {
								field = "ability.progress_percent_to_next_charge",
								kind = "source",
								source = "player_2",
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
					visible = {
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
								{
									join = "or",
									lhs = {
										field = "ability.progress_percent_to_next_charge",
										kind = "source",
										source = "player_2",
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
										field = "ability.progress_percent_to_next_charge",
										kind = "source",
										source = "player_2",
									},
									op = "changed",
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			id = "ability_charging__80",
			label = "Ability (Charging > 80%)",
			offset = {
				-1494,
				298,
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
						kind = "thresholds",
						thresholds = {
							current = {
								field = "ability.progress_percent_to_next_charge",
								kind = "source",
								source = "player_2",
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
										237,
										255,
										15,
									},
									pct = 80,
								},
								{
									color = {
										255,
										237,
										255,
										15,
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
								source = "player_2",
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
					visible = {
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
								{
									join = "or",
									lhs = {
										field = "ability.progress_percent_to_next_charge",
										kind = "source",
										source = "player_2",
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
										field = "ability.progress_percent_to_next_charge",
										kind = "source",
										source = "player_2",
									},
									op = "changed",
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			id = "ability_icon_charging__80",
			label = "Ability Icon (Charging > 80%)",
			offset = {
				-1494,
				298,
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
				visible = false,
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
					text = {
						field = "blitz.count",
						kind = "source",
						source = "player_2",
					},
					text2 = {
						kind = "fixed",
					},
					text3 = {
						field = "blitz.max_count",
						kind = "source",
						source = "player_2",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "or",
									lhs = {
										field = "blitz.uses_charges",
										kind = "source",
										source = "player_2",
										value = "uses",
									},
									op = "true",
								},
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
						kind = "conditions",
					},
				},
			},
			id = "blitz_detail_text",
			label = "Blitz Detail Text",
			offset = {
				-1519,
				322,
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
						kind = "thresholds",
						thresholds = {
							current = {
								field = "blitz.count_percent",
								kind = "source",
								source = "player_2",
								value = 0,
							},
							list = {
								{
									color = {
										255,
										172,
										40,
										40,
									},
									pct = 0,
								},
								{
									color = {
										255,
										214,
										214,
										73,
									},
									pct = 1,
								},
								{
									color = {
										255,
										214,
										214,
										73,
									},
									pct = 25,
								},
								{
									color = {
										255,
										248,
										255,
										15,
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
					material = {
						body = "local rechargable = sources.player_2 and sources.player_2.blitz and sources.player_2.blitz.is_refilling\
\
if rechargable then\
    -- Lightning Bolt\
    material = \"content/ui/materials/icons/presets/preset_11\"\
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
										source = "player_2",
										value = "uses",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "blitz.count",
										kind = "source",
										source = "player_2",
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
										source = "player_2",
									},
									op = "changed",
								},
								{
									join = "or",
									lhs = {
										field = "blitz.uses_charges",
										kind = "source",
										source = "player_2",
										value = "uses",
									},
									op = "true",
								},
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
						kind = "conditions",
					},
				},
			},
			id = "blitz_icon_changed_and__2",
			label = "Blitz Icon (Changed and < 2)",
			offset = {
				-1519,
				301,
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
					delay = 0.29999999999999999,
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
						source = "player_2",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "equipment.ranged_uses_ammo",
										kind = "source",
										source = "player_2",
									},
									op = "true",
								},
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
						kind = "conditions",
					},
				},
			},
			id = "ammo_detail",
			label = "Ammo Detail",
			offset = {
				-1547,
				322,
			},
			style = {
				align = "top_center",
				color = {
					255,
					255,
					255,
					255,
				},
				font_size = 15,
				shadow = true,
				size = {
					30,
					15,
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
								source = "player_2",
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
										source = "player_2",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "t.held",
										kind = "source",
										source = "keys",
									},
									op = "true",
								},
								{
									join = "or",
									lhs = {
										field = "equipment.ranged_uses_ammo",
										kind = "source",
										source = "player_2",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "equipment.ammo_reserve_percent",
										kind = "source",
										source = "player_2",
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
			id = "ammo_icon_reserve__34",
			label = "Ammo Icon (Reserve < 34%)",
			offset = {
				-1549,
				295,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					35,
					35,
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
								source = "player_2",
								value = 0,
							},
							list = {
								{
									color = {
										0,
										120,
										220,
										255,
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
						kind = "fixed",
					},
					opacity = {
						kind = "fixed",
					},
					visible = {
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
						kind = "conditions",
					},
				},
			},
			id = "toughness_detail_icon",
			label = "Toughness Detail Icon",
			offset = {
				-1592,
				292,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					50,
					50,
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
					opacity = {
						kind = "fixed",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "state.downed",
										kind = "source",
										source = "player_2",
									},
									op = "false",
								},
								{
									join = "and",
									lhs = {
										field = "status.toughness",
										kind = "source",
										source = "player_2",
									},
									op = "<",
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
			id = "toughness_broken_icon",
			label = "Toughness Broken Icon",
			offset = {
				-1588,
				297,
			},
			style = {
				color = {
					255,
					114,
					0,
					0,
				},
				size = {
					45,
					45,
				},
				transition = {
					fade_out = 0.20000000000000001,
					linger = 0.5,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/icons/circumstances/havoc/havoc_mutator_rotten_armor",
			},
		},
		{
			callbacks = {
				value = {
					text = {
						field = "status.health",
						kind = "source",
						source = "player_2",
					},
					text3 = {
						field = "status.health_max",
						kind = "source",
						source = "player_2",
					},
					visible = {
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
						kind = "conditions",
					},
				},
			},
			id = "health_detail_text",
			label = "Health Detail Text",
			offset = {
				-1537,
				278,
			},
			style = {
				decimals = 1,
				decimals3 = 1,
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
						kind = "thresholds",
						thresholds = {
							current = {
								field = "state.disabled",
								kind = "source",
								source = "player_2",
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
						source = "player_2",
					},
					max = {
						kind = "fixed",
					},
					segments = {
						field = "status.wounds_max",
						kind = "source",
						source = "player_2",
					},
					visible = {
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
								{
									join = "or",
									lhs = {
										field = "state.downed",
										kind = "source",
										source = "player_2",
									},
									op = "true",
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			id = "health_detail_bar",
			label = "Health Detail Bar",
			offset = {
				-1535,
				265,
			},
			style = {
				color = {
					255,
					221,
					120,
					255,
				},
				size = {
					150,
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
						field = "status.corruption_percent",
						kind = "source",
						source = "player_2",
					},
					segments = {
						field = "status.wounds_max",
						kind = "source",
						source = "player_2",
					},
					visible = {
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
						kind = "conditions",
					},
				},
			},
			id = "corruption_detail_bar_2",
			label = "Corruption Detail Bar",
			offset = {
				-1535,
				265,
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
					150,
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
					color = {
						kind = "thresholds",
						thresholds = {
							current = {
								field = "status.health_percent",
								kind = "source",
								source = "player_2",
								value = false,
							},
							list = {
								{
									color = {
										255,
										255,
										137,
										137,
									},
									pct = 5,
								},
								{
									color = {
										255,
										255,
										243,
										137,
									},
									pct = 15,
								},
								{
									color = {
										255,
										241,
										255,
										137,
									},
									pct = 25,
								},
								{
									color = {
										255,
										188,
										255,
										137,
									},
									pct = 50,
								},
								{
									color = {
										255,
										153,
										255,
										137,
									},
									pct = 75,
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
								field = "state.downed",
								kind = "source",
								source = "player_2",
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
								{
									join = "or",
									lhs = {
										field = "status.health_percent",
										kind = "source",
										source = "player_2",
									},
									op = "changed",
								},
								{
									join = "or",
									lhs = {
										field = "state.requires_help",
										kind = "source",
										source = "player_2",
									},
									op = "true",
								},
								{
									join = "or",
									lhs = {
										field = "status.health",
										kind = "source",
										source = "player_2",
									},
									op = "<",
									rhs = {
										kind = "fixed",
										value = 100,
									},
								},
								{
									join = "or",
									lhs = {
										field = "status.wounds",
										kind = "source",
										source = "player_2",
									},
									op = "==",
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
			id = "health_icon",
			label = "Health Icon",
			offset = {
				-1591,
				255,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					50,
					50,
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
					visible = {
						conditions = {
							rows = {
								{
									join = "or",
									lhs = {
										field = "status.wounds",
										kind = "source",
										source = "player_2",
									},
									op = "==",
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
			id = "last_wound",
			label = "Last Wound",
			offset = {
				-1582,
				263,
			},
			style = {
				color = {
					255,
					137,
					56,
					199,
				},
				size = {
					35,
					35,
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
					color = {
						field = "identity.slot_color",
						kind = "source",
						source = "player_2",
					},
					text = {
						field = "identity.text_icon",
						kind = "source",
						source = "player_2",
					},
					text2 = {
						kind = "fixed",
					},
					text3 = {
						field = "profile.name",
						kind = "source",
						source = "player_2",
					},
					text5 = {
						field = "profile.total_level",
						kind = "source",
						source = "player_2",
					},
					visible = {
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
								{
									join = "or",
									lhs = {
										field = "status.health_percent",
										kind = "source",
										source = "player_2",
									},
									op = "changed",
								},
								{
									join = "and",
									lhs = {
										field = "status.corruption_percent",
										kind = "source",
										source = "player_2",
									},
									op = ">=",
									rhs = {
										kind = "fixed",
										value = 50,
									},
								},
								{
									join = "or",
									lhs = {
										field = "state.requires_help",
										kind = "source",
										source = "player_2",
									},
									op = "true",
								},
								{
									join = "or",
									lhs = {
										field = "status.health",
										kind = "source",
										source = "player_2",
									},
									op = "<",
									rhs = {
										kind = "fixed",
										value = 100,
									},
								},
								{
									join = "or",
									lhs = {
										field = "status.wounds",
										kind = "source",
										source = "player_2",
									},
									op = "==",
									rhs = {
										kind = "fixed",
										value = 1,
									},
								},
								{
									join = "or",
									lhs = {
										field = "status.toughness",
										kind = "source",
										source = "player_2",
									},
									op = "<",
									rhs = {
										kind = "fixed",
										value = 1,
									},
								},
								{
									join = "and",
									lhs = {
										field = "state.downed",
										kind = "source",
										source = "player_2",
									},
									op = "false",
								},
								{
									join = "or",
									lhs = {
										field = "state.alive",
										kind = "source",
										source = "player_2",
									},
									op = "changed",
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			id = "player_name",
			label = "Player Name",
			offset = {
				-1587,
				238,
			},
			style = {
				segment_order = {
					1,
					2,
					3,
					4,
					5,
				},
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
				text = "Text",
				text2 = " ",
				text4 = " -  ",
				value_mode = "chain",
			},
		},
		{
			callbacks = {
				value = {
					text = {
						field = "profile.account_name",
						kind = "source",
						source = "player_2",
					},
					visible = {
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
						kind = "conditions",
					},
				},
			},
			id = "player_account_name_detail",
			label = "Player Account Name Detail",
			offset = {
				-1540,
				225,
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
				shadow = true,
				size = {
					500,
					15,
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
					material = {
						kind = "fixed",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "state.requires_help",
										kind = "source",
										source = "player_2",
									},
									op = "true",
								},
							},
						},
						kind = "conditions",
					},
				},
			},
			id = "needs_help_enable_if_not_using_bdi",
			label = "Needs Help (Enable if Not Using BDI)",
			offset = {
				-1544,
				264,
			},
			style = {
				color = {
					255,
					114,
					0,
					0,
				},
				size = {
					75,
					75,
				},
				visible = false,
			},
			type = "rect",
			values = {
				material = "content/ui/materials/icons/player_states/incapacitated",
			},
		},
	},
	offset = {
		23,
		135,
	},
	opacity = {
		kind = "fixed",
		value = 0.80000000000000004,
	},
	save_name = "owo_ally_icons",
	scale_anchor = "origin",
	screen_anchor = "left",
	summary = "Contextual Icons indicating imminent danger and available equipment.",
	tags = {
		"ally",
		"team",
	},
	transition = {
		fade_out = 0.25,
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
						source = "player_2",
					},
					op = "true",
				},
				{
					join = "and",
					lhs = {
						field = "state.bot",
						kind = "source",
						source = "player_2",
					},
					op = "false",
				},
			},
		},
		kind = "conditions",
	},
}