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
	mod_version = 3,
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
					material = {
						field = "profile.portrait",
						kind = "source",
						source = "player_1",
					},
				},
			},
			id = "profile",
			label = "Profile",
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
		{
			callbacks = {
				value = {
					material = {
						field = "ability.icon",
						kind = "source",
						source = "player_1",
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
					color = {
						kind = "fixed",
					},
					material = {
						field = "equipment.ranged_icon",
						kind = "source",
						source = "player_1",
					},
				},
			},
			id = "secondary_weapon_ranged",
			label = "Secondary Weapon (Ranged)",
			offset = {
				479,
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
						field = "equipment.melee_icon",
						kind = "source",
						source = "player_1",
					},
				},
			},
			id = "primary_weapon_melee",
			label = "Primary Weapon (Melee)",
			offset = {
				322,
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
						field = "blitz.icon",
						kind = "source",
						source = "player_1",
					},
				},
			},
			id = "blitz",
			label = "Blitz",
			offset = {
				258,
				162,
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
	version = 6,
}