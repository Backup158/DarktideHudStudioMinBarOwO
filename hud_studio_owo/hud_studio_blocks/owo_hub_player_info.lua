return {
	design_aspect = 1.7777777777777777,
	design_hud_scale = 0.59999999999999998,
	design_resolution = {
		1920,
		1080,
	},
	gamemodes = {
		mourningstar = true,
	},
	grid_cols = 0,
	grid_rows = 0,
	label = "OwO Hub Player Info",
	library_label = "OwO Hub Player Info",
	localizations = {},
	member_id = "owo_hub_player_info",
	mod_version = 8,
	name = "owo_hub_player_info",
	nodes = {
		{
			callbacks = {
				value = {
					color = {
						field = "identity.slot_color",
						kind = "source",
						source = "player_1",
					},
					segment_visible = {
						kind = "fixed",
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
						conditions = {
							rows = {},
						},
						kind = "conditions",
					},
				},
			},
			id = "player_name",
			label = "Player Name",
			offset = {
				209,
				144,
			},
			style = {
				hide_when2 = "zero",
				prefix2 = "",
				prefix5 = " ",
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
							rows = {},
						},
						kind = "conditions",
					},
				},
			},
			id = "player_account_name_detail",
			label = "Player Account Name Detail",
			offset = {
				240,
				127,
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
		{
			callbacks = {
				value = {
					color = {
						kind = "fixed",
					},
					material = {
						field = "equipment.icon",
						kind = "source",
						options = {
							weapon = "ranged",
						},
						source = "player_1",
					},
					shift = {
						body = "shift = workspace.shift_left_for_abilities_and_keystone(vars.has_2nd_ability, vars.has_blitz, vars.has_ability, vars.has_keystone)",
						kind = "code",
					},
				},
			},
			id = "secondary_weapon_ranged",
			label = "Secondary Weapon (Ranged)",
			offset = {
				534,
				162,
			},
			style = {
				color = {
					255,
					255,
					139,
					188,
				},
				size = {
					175,
					75,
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
					material = {
						field = "equipment.icon",
						kind = "source",
						options = {
							weapon = "melee",
						},
						source = "player_1",
					},
					shift = {
						body = "shift = workspace.shift_left_for_abilities_and_keystone(vars.has_2nd_ability, vars.has_blitz, vars.has_ability, vars.has_keystone)",
						kind = "code",
					},
				},
			},
			id = "primary_weapon_melee",
			label = "Primary Weapon (Melee)",
			offset = {
				370,
				161,
			},
			style = {
				color = {
					255,
					134,
					211,
					122,
				},
				size = {
					175,
					75,
				},
			},
			type = "rect",
			values = {
				clip_amount = 75,
				uv = "flip_none",
			},
		},
		{
			callbacks = {
				value = {
					material = {
						field = "talents.keystone.icon",
						kind = "source",
						options = {
							fill_behaviour = "full",
							mask = "circle_frame_horde_mask",
						},
						source = "player_1",
					},
					shift = {
						body = "shift = workspace.shift_left_for_abilities(vars.has_2nd_ability, vars.has_blitz, vars.has_ability)",
						kind = "code",
					},
					visible = {
						kind = "variable",
						variable = "has_keystone",
					},
				},
			},
			id = "keystone",
			label = "Keystone",
			offset = {
				314,
				165,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					63,
					63,
				},
			},
			type = "rect",
			values = {},
		},
		{
			callbacks = {
				value = {
					material = {
						kind = "fixed",
					},
					shift = {
						body = "shift = workspace.shift_left_for_abilities(vars.has_2nd_ability, vars.has_blitz, vars.has_ability)",
						kind = "code",
					},
					visible = {
						kind = "variable",
						variable = "has_keystone",
					},
				},
			},
			id = "keystone_border",
			label = "Keystone Border",
			offset = {
				314,
				165,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					65,
					65,
				},
			},
			type = "rect",
			values = {
				material = "content/ui/materials/icons/talents/menu/frame_inactive",
			},
		},
		{
			callbacks = {
				value = {
					material = {
						field = "ability.secondary.icon",
						kind = "source",
						source = "player_1",
					},
					shift = {
						body = "shift = workspace.shift_left_for_abilities(vars.has_2nd_ability, vars.has_blitz, vars.has_ability)",
						kind = "code",
					},
				},
			},
			id = "sister_ability_2",
			label = "Sister ability 2",
			offset = {
				267,
				175,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					47,
					46,
				},
			},
			type = "rect",
			values = {},
		},
		{
			callbacks = {
				value = {
					material = {
						field = "ability.icon_frame",
						kind = "source",
						source = "player_1",
					},
					shift = {
						body = "shift = workspace.shift_left_for_abilities(vars.has_2nd_ability, vars.has_blitz, vars.has_ability)",
						kind = "code",
					},
					visible = {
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
						kind = "conditions",
					},
				},
			},
			id = "sister_ability_2_border",
			label = "Sister Ability 2 Border",
			offset = {
				254,
				160,
			},
			style = {
				color = {
					120,
					255,
					255,
					255,
				},
				size = {
					74,
					75,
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
					shift = {
						body = "shift = workspace.shift_left_for_abilities(vars.has_2nd_ability, vars.has_blitz, vars.has_ability)",
						kind = "code",
					},
				},
			},
			id = "blitz_copy",
			label = "Blitz",
			offset = {
				255,
				164,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					69,
					69,
				},
			},
			type = "rect",
			values = {},
		},
		{
			callbacks = {
				value = {
					material = {
						field = "ability.icon",
						kind = "source",
						source = "player_1",
					},
					shift = {
						kind = "fixed",
					},
				},
			},
			id = "ability",
			label = "Ability",
			offset = {
				209,
				171,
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
			values = {},
		},
		{
			callbacks = {
				value = {
					material = {
						field = "ability.icon_frame",
						kind = "source",
						source = "player_1",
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
										field = "ability.is_equipped",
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
			id = "ability_border",
			label = "Ability Border",
			offset = {
				198,
				159,
			},
			style = {
				color = {
					120,
					255,
					255,
					255,
				},
				size = {
					74,
					75,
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
				},
			},
			id = "portrait",
			label = "Portrait",
			offset = {
				116,
				128,
			},
			style = {
				color = {
					255,
					255,
					255,
					255,
				},
				size = {
					90,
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
				},
			},
			id = "insignia",
			label = "Insignia",
			offset = {
				71,
				138,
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
			values = {},
		},
	},
	offset = {
		-394,
		661,
	},
	save_name = "owo_hub_player_info",
	scale_anchor = "origin",
	screen_anchor = "bottom",
	summary = "Player info showing equipment and cosmetics.",
	tags = {
		"ability",
		"ally",
		"blitz",
		"player",
		"team",
	},
	variables = {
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
									join = "or",
									lhs = {
										field = "blitz.id",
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
			id = "has_blitz",
			type = "bool",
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
										field = "talents.keystone.equipped",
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
			id = "has_keystone",
			type = "bool",
		},
	},
	version = 10,
	visible = {
		kind = "conditions",
	},
}