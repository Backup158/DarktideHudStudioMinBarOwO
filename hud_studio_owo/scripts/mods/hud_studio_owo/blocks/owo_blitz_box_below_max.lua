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
	label = "OwO Blitz Box (Below Max)",
	library_label = "OwO Blitz Box (Below Max)",
	localizations = {},
	member_id = "owo_blitz_box_below_max",
	mod_version = 8,
	name = "owo_blitz_box_below_max",
	nodes = {
		{
			callbacks = {
				value = {
					material = {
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
			classes = {
				dauntless = true,
			},
			id = "sister_faith",
			label = "Sister Faith",
			offset = {
				81,
				828,
			},
			style = {
				color = {
					255,
					237,
					255,
					15,
				},
				size = {
					62,
					62,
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
					shift = {
						body = "-- Shift up if only second ability is equipped without primary\
if vars.shift_if_empty_space and not (sources and sources.player_1 and sources.player_1.ability and sources.player_1.ability.is_equipped) then\
    shift = {0, -21}\
end",
						kind = "code",
					},
					text = {
						field = "ability.secondary.charges",
						kind = "source",
						source = "player_1",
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
										field = "inspect.held",
										kind = "source",
										source = "actions",
									},
									op = "true",
								},
								{
									join = "or",
									lhs = {
										field = "ability.charges",
										kind = "source",
										source = "player_1",
									},
									op = "decreased",
								},
								{
									join = "or",
									lhs = {
										field = "ability.secondary.charges",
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
			classes = {
				dauntless = true,
			},
			id = "sister_2nd_ability_uses_available",
			label = "Sister 2nd Ability Uses Available",
			offset = {
				77,
				849,
			},
			style = {
				hide_when = "zero",
				prefix = " ",
				segment_order = {
					1,
				},
				shadow = true,
				size = {
					160,
					22,
				},
				transition = {
					fade_out = 0.80000000000000004,
					linger = 0.20000000000000001,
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
					text = {
						field = "ability.charges",
						kind = "source",
						source = "player_1",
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
										field = "inspect.held",
										kind = "source",
										source = "actions",
									},
									op = "true",
								},
								{
									join = "or",
									lhs = {
										field = "ability.charges",
										kind = "source",
										source = "player_1",
									},
									op = "decreased",
								},
								{
									join = "or",
									lhs = {
										field = "ability.secondary.charges",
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
			classes = {
				dauntless = true,
			},
			id = "sister_ability_uses_available_copy",
			label = "Sister Ability Uses Available",
			offset = {
				81,
				828,
			},
			style = {
				hide_when = "zero",
				prefix = " ",
				segment_order = {
					1,
				},
				shadow = true,
				size = {
					160,
					22,
				},
				transition = {
					fade_out = 0.80000000000000004,
					linger = 0.20000000000000001,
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
						field = "blitz.icon",
						kind = "source",
						source = "player_1",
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
			id = "blitz_icon_copy",
			label = "Blitz Icon",
			offset = {
				81,
				828,
			},
			style = {
				color = {
					255,
					237,
					255,
					15,
				},
				size = {
					62,
					62,
				},
			},
			type = "rect",
			values = {},
		},
		{
			callbacks = {
				value = {
					text = {
						field = "blitz.cooldown_seconds_to_next_charge",
						kind = "source",
						source = "player_1",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "blitz.progress_percent_to_next_charge",
										kind = "source",
										source = "player_1",
									},
									op = ">",
									rhs = {
										kind = "fixed",
										value = 33,
									},
								},
								{
									join = "and",
									lhs = {
										field = "ability.charges",
										kind = "source",
										source = "player_1",
									},
									op = "<",
									rhs = {
										field = "ability.max_charges",
										kind = "source",
										source = "player_1",
									},
								},
								{
									join = "or",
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
			id = "seconds_to_next_charge",
			label = "Seconds to next charge",
			offset = {
				155,
				827,
			},
			style = {
				color = {
					255,
					134,
					211,
					122,
				},
				decimals = 1,
				font_size = 37,
				shadow = true,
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
					text = {
						field = "blitz.progress_percent_to_next_charge",
						kind = "source",
						source = "player_1",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "blitz.progress_percent_to_next_charge",
										kind = "source",
										source = "player_1",
									},
									op = "between",
									rhs = {
										kind = "fixed",
										value = 70,
									},
									rhs2 = {
										kind = "fixed",
										value = 95,
									},
								},
								{
									join = "or",
									lhs = {
										field = "t.held",
										kind = "source",
										source = "keys",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "blitz.uses_charges",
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
			id = "progress_to_next_charge",
			label = "Progress to next charge",
			offset = {
				162,
				827,
			},
			style = {
				color = {
					255,
					134,
					211,
					122,
				},
				font_size = 37,
				shadow = true,
				size = {
					95,
					50,
				},
				visible = false,
			},
			type = "text",
			values = {
				mode = "fixed",
				text = "Text",
				text2 = "%",
				value_mode = "chain",
			},
		},
		{
			callbacks = {
				value = {
					current = {
						field = "blitz.progress_percent_to_next_charge",
						kind = "source",
						source = "player_1",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "blitz.progress_percent_to_next_charge",
										kind = "source",
										source = "player_1",
									},
									op = "between",
									rhs = {
										kind = "fixed",
										value = 70,
									},
									rhs2 = {
										kind = "fixed",
										value = 95,
									},
								},
								{
									join = "or",
									lhs = {
										field = "t.held",
										kind = "source",
										source = "keys",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "blitz.uses_charges",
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
			id = "progress_to_next_charge_bar",
			label = "Progress to next charge bar",
			offset = {
				158,
				828,
			},
			style = {
				color = {
					255,
					237,
					255,
					15,
				},
				orientation = "bottom_top",
				size = {
					15,
					46,
				},
				visible = false,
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
						field = "blitz.max_count",
						kind = "source",
						source = "player_1",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "blitz.is_equipped",
										kind = "source",
										source = "player_1",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "blitz.uses_charges",
										kind = "source",
										source = "player_1",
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
									op = "==",
									rhs = {
										kind = "fixed",
										value = 1,
									},
								},
								{
									join = "and",
									lhs = {
										field = "blitz.max_count",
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
										field = "t.held",
										kind = "source",
										source = "keys",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "blitz.uses_charges",
										kind = "source",
										source = "player_1",
									},
									op = "true",
								},
								{
									join = "or",
									lhs = {
										field = "inspect.held",
										kind = "source",
										source = "actions",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "blitz.is_equipped",
										kind = "source",
										source = "player_1",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "blitz.uses_charges",
										kind = "source",
										source = "player_1",
										value = "charges",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "blitz.max_count",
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
			id = "max_last_in_hand",
			label = "Max (Last in hand)",
			offset = {
				132,
				850,
			},
			style = {
				color = {
					255,
					154,
					154,
					154,
				},
				shadow = true,
				size = {
					43,
					22,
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
					text = {
						field = "blitz.count",
						kind = "source",
						source = "player_1",
					},
					visible = {
						conditions = {
							rows = {
								{
									join = "and",
									lhs = {
										field = "blitz.is_equipped",
										kind = "source",
										source = "player_1",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "blitz.uses_charges",
										kind = "source",
										source = "player_1",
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
									op = "==",
									rhs = {
										kind = "fixed",
										value = 1,
									},
								},
								{
									join = "and",
									lhs = {
										field = "blitz.max_count",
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
										field = "t.held",
										kind = "source",
										source = "keys",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "blitz.uses_charges",
										kind = "source",
										source = "player_1",
									},
									op = "true",
								},
								{
									join = "or",
									lhs = {
										field = "inspect.held",
										kind = "source",
										source = "actions",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "blitz.is_equipped",
										kind = "source",
										source = "player_1",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "blitz.uses_charges",
										kind = "source",
										source = "player_1",
										value = "charges",
									},
									op = "true",
								},
								{
									join = "and",
									lhs = {
										field = "blitz.max_count",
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
			id = "charges_last_in_hand",
			label = "Charges (Last in hand)",
			offset = {
				132,
				827,
			},
			style = {
				shadow = true,
				size = {
					58,
					22,
				},
			},
			type = "text",
			values = {
				mode = "fixed",
				text = "Text",
			},
		},
	},
	offset = {
		26,
		-1,
	},
	opacity = {
		kind = "fixed",
		value = 0.67000000000000004,
	},
	save_name = "owo_blitz_box_below_max",
	scale_anchor = "center",
	screen_anchor = "bottom",
	summary = "Show blitz count when last is in hand. Show all on hotkey and inspect. Progress does not include talents because go die.\
Also shows amount of available uses of Sister Novitiate abilities (on demand only)",
	tags = {
		"blitz",
	},
	transition = {
		fade_out = 0.20000000000000001,
	},
	variables = {
		{
			binding = {
				kind = "fixed",
				value = "true",
			},
			exposed = true,
			id = "shift_if_empty_space",
			options = {
				"true",
				"false",
			},
			type = "enum",
		},
	},
	version = 10,
	visible = {
		conditions = {
			rows = {
				{
					join = "or",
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
						field = "blitz.count",
						kind = "source",
						source = "player_1",
					},
					op = "<",
					rhs = {
						field = "blitz.max_count",
						kind = "source",
						source = "player_1",
						value = 0,
					},
				},
				{
					join = "or",
					lhs = {
						field = "blitz.is_equipped",
						kind = "source",
						source = "player_1",
					},
					op = "true",
					rhs = {
						field = "blitz.max_count",
						kind = "source",
						source = "player_1",
					},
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
						value = "dauntless",
					},
				},
				{
					join = "and",
					lhs = {
						field = "ability.charges",
						kind = "source",
						source = "player_1",
					},
					op = "<",
					rhs = {
						field = "ability.max_charges",
						kind = "source",
						source = "player_1",
					},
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
						value = "dauntless",
					},
				},
				{
					join = "and",
					lhs = {
						field = "ability.secondary.charges",
						kind = "source",
						source = "player_1",
					},
					op = "<",
					rhs = {
						field = "ability.secondary.max_charges",
						kind = "source",
						source = "player_1",
					},
				},
			},
		},
		kind = "conditions",
	},
}