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
	mod_version = 7,
	name = "owo_ally_icons_highlight",
	nodes = {
		{
			callbacks = {
				value = {
					material = {
						field = "pocketables.icon_small",
						kind = "source",
						source = "player_1",
					},
					visible = {
						body = "-- Always show if hotkey was held\
local hotkey_held = sources.keys and sources.keys.t and sources.keys.t.held\
if hotkey_held then return true end\
\
-- Has Deployable\
local player_alive = sources.player_1 and sources.player_1.state and sources.player_1.state.alive\
local deployable_held = player_alive and sources.player_1.pocketables and sources.player_1.pocketables.deployable_is_held\
--     Just picked up\
local deployable_picked_up = anim.changed(state, \"pocketable_icon_linger_on_pickup_visible_2\", deployable_held)\
if deployable_picked_up then return true end\
--     Status changed\
-- Player status charges (gets disabled or dies)\
local player_disabled = sources.player_1 and sources.player_1.state and sources.player_1.state.disabled\
if player_disabled and (player_disabled ~= 0) then return true end\
local player_alive_changed = anim.changed(state, \"pocketable_icon_linger_on_pickup_visible_3\", player_alive)\
if player_alive_changed then return true end\
\
-- Visibility based on deployable ID\
local deployable_id = tostring(sources.player_1 and sources.player_1.pocketables and sources.player_1.pocketables.id)\
--     Medical crate\
--     Show if teammates are missing the amount it can heal (not accounting for Field Improv corrution)\
if (deployable_id == \"med_crate_pocketable\") then\
    --     500 hitpoints is the max heal\
    local medical_crate_heal_amount = 500\
    local allied_missing_health = 0\
    -- Check each team member to find total missing hp\
    for i = 1, 4 do\
        local player = sources[\"player_\"..tostring(ally_iterator)]\
        -- If alive and not bot, add missing health to tracker\
        if player and player.state and (player.state.alive) and (not player.state.bot) then\
           local player_missing_health = 0\
            if player.status then\
                player_missing_health = player.status.health_max - player.status.health\
            end\
            allied_missing_health = allied_missing_health + player_missing_health\
        end\
    end\
    -- show if missing\
    if allied_missing_health >= medical_crate_heal_amount then return true end\
--      Ammo Crate\
--      Show if at least 2 teammates <20% or at least 3 <50%\
elseif (deployable_id == \"ammo_cache_pocketable\") then\
    --     400% by default. Not accounting for Havoc\
    local ammo_crate_restore_percentage = 400\
    local players_real_low = 0\
    local players_half_ammo = 0\
    -- Check each team member to find total missing ammo\
    for i = 1, 4 do\
        local player = sources[\"player_\"..tostring(ally_iterator)]\
        -- If alive, not bot, and uses ammo, add missing ammo to tracker\
        if player and (player.state and player.state.alive and (player.state.bot == 0)) and (player.equipment and player.ranged_uses_ammo and player.ranged_uses_ammo ~= 0) then\
           if (player.ammo_reserve_percent < 50) then\
              players_half_ammo = players_half_ammo + 1\
              if (player.ammo_reserve_percent < 20) then\
                  players_real_low = players_real_low + 1\
              end\
           end\
        end\
    end\
    -- Show if missing enough ammo\
    if (players_half_ammo >= 3) or (players_real_low >= 2) then\
        return true\
    end\
end\
\
visible = false",
						kind = "code",
					},
				},
			},
			gamemodes = {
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
-- Exit if no stimm held\
if not (sources and sources.player_1 and sources.player_1.stimms and sources.player_1.stimms.held ) then\
    return nil\
end\
\
local vanilla_stimm_color = sources.player_1.stimms.held_color or { 255, 255, 255, 255 }\
color = vanilla_stimm_color\
\
-- Uses color from RecolorStimms. Defaults to vanilla\
if state.RecolorStimms then\
    local held_stimm_id = sources.player_1.stimms.id\
    -- Break if no stimm id found somehow\
    if not (\
        (held_stimm_id) \
        and (type(held_stimm_id) == \"string\")\
        ) then \
        return color \
    end\
    \
    -- RecolorStimms registers widgets for each stimm using the internal name and a suffix\
    local custom_stimm_color = state.RecolorStimms:get(held_stimm_id..\"_color\")\
    color = custom_stimm_color or vanilla_stimm_color\
end\
",
						kind = "code",
					},
					material = {
						field = "stimms.icon_small",
						kind = "source",
						source = "player_1",
					},
					visible = {
						body = "-- Hotkey Override On Demand\
local held_hotkey = sources.keys and sources.keys.t and sources.keys.t.held\
if (held_hotkey and held_hotkey ~= 0) then return true end\
\
-- Checks if Player has Stimm\
local player_alive = sources.player_1 and sources.player_1.state and sources.player_1.state.alive\
local player_has_stimm = player_alive and sources.player_1 and sources.player_1.stimms and sources.player_1.stimms.held\
\
-- Player status charges (gets disabled or dies)\
local player_disabled = sources.player_1 and sources.player_1.state and sources.player_1.state.disabled\
if player_disabled then return true end\
local player_alive_changed = anim.changed(state, \"stimm_icon_appear_if_ally_on_last_wound_visible_4\", player_alive)\
if player_alive_changed then return true end\
\
-- This player has heal stimm and any teammate is on their last wound\
local player_has_heal_stimm = player_has_stimm and (sources.player_1.stimms.id == \"syringe_corruption_pocketable\")\
if (player_has_heal_stimm) then\
    local ally_is_last_wound = false\
    local ally_iterator = 1\
    while (not ally_is_last_wound) and (ally_iterator <= 4) do\
        local current_ally = sources[\"player_\"..tostring(ally_iterator)]\
        if (current_ally and current_ally.state and ((not current_ally.state.bot) and current_ally.state.alive)) and\
        (current_ally and current_ally.status and current_ally.status.wounds) then\
            -- If ally is on 1 wound\
            if (tonumber(current_ally.status.wounds) == 1) then\
              return true\
            end\
        end\
        ally_iterator = ally_iterator + 1\
    end\
end\
\
visible = false",
						kind = "code",
					},
				},
			},
			gamemodes = {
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
							},
						},
						kind = "conditions",
					},
				},
			},
			id = "ability_detail",
			label = "Ability Detail",
			offset = {
				-1432,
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
					text = {
						field = "ability.progress_percent_to_next_charge",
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
							},
						},
						kind = "conditions",
					},
				},
			},
			gamemodes = {
				meatgrinder = true,
				mission = true,
			},
			id = "ability_charge_detail",
			label = "Ability Charge Detail",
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
						conditions = {
							rows = {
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
					segment_visible2 = {
						conditions = {
							rows = {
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
					segment_visible3 = {
						conditions = {
							rows = {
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
				segment_order = {
					1,
					2,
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
				text2 = "/",
				value_mode = "chain",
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
				mourningstar = true,
			},
			id = "blitz_icon_detail_hub",
			label = "Blitz Icon Detail (Hub)",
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
										field = "t.held",
										kind = "source",
										source = "keys",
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
			gamemodes = {
				meatgrinder = true,
				mission = true,
			},
			id = "toughness_detail_icon",
			label = "Toughness Detail Icon",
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
										source = "player_1",
									},
									op = "false",
								},
								{
									join = "and",
									lhs = {
										field = "status.toughness",
										kind = "source",
										source = "player_1",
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
			gamemodes = {
				meatgrinder = true,
				mission = true,
			},
			id = "toughness_broken_icon",
			label = "Toughness Broken Icon",
			offset = {
				-1612,
				272,
			},
			style = {
				color = {
					255,
					114,
					0,
					0,
				},
				size = {
					65,
					65,
				},
				transition = {
					fade_out = 0.20000000000000001,
					linger = 0.5,
				},
				visible = false,
			},
			type = "rect",
			values = {
				material = "content/ui/materials/icons/circumstances/havoc/havoc_mutator_rotten_armor",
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
			gamemodes = {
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
			gamemodes = {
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
			gamemodes = {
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
						kind = "thresholds",
						thresholds = {
							current = {
								field = "status.health_percent",
								kind = "source",
								source = "player_1",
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
										source = "player_1",
									},
									op = "changed",
								},
								{
									join = "or",
									lhs = {
										field = "state.requires_help",
										kind = "source",
										source = "player_1",
									},
									op = "true",
								},
								{
									join = "or",
									lhs = {
										field = "status.health",
										kind = "source",
										source = "player_1",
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
						kind = "conditions",
					},
				},
			},
			gamemodes = {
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
					visible = {
						conditions = {
							rows = {
								{
									join = "or",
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
						kind = "conditions",
					},
				},
			},
			gamemodes = {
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
					color = {
						field = "identity.slot_color",
						kind = "source",
						source = "player_1",
					},
					text = {
						field = "identity.text_icon",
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
										source = "player_1",
									},
									op = "changed",
								},
								{
									join = "and",
									lhs = {
										field = "status.corruption_percent",
										kind = "source",
										source = "player_1",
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
										source = "player_1",
									},
									op = "true",
								},
								{
									join = "or",
									lhs = {
										field = "status.health",
										kind = "source",
										source = "player_1",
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
										source = "player_1",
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
										source = "player_1",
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
										source = "player_1",
									},
									op = "false",
								},
								{
									join = "or",
									lhs = {
										field = "state.alive",
										kind = "source",
										source = "player_1",
									},
									op = "changed",
								},
							},
						},
						kind = "conditions",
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
				prefix5 = "  ",
				segment_order = {
					1,
					3,
					5,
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
		{
			callbacks = {
				value = {
					material = {
						field = "equipment.ranged_icon",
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
					100,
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
						field = "equipment.melee_icon",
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
					100,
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
						field = "profile.portrait",
						kind = "source",
						source = "player_1",
					},
				},
			},
			gamemodes = {
				mourningstar = true,
			},
			id = "icon_hub_only",
			label = "Icon (Hub only)",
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
				mourningstar = true,
			},
			id = "insignia_detail_hub_only",
			label = "Insignia Detail (Hub only)",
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
			id = "needs_help_enable_if_not_using_bdi",
			label = "Needs Help (Enable if Not Using BDI)",
			offset = {
				-1563,
				269,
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
		43,
		-34,
	},
	opacity = {
		kind = "fixed",
		value = 0.80000000000000004,
	},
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
	version = 6,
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