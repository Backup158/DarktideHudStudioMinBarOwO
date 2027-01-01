return {
	author = "Backup158",
	blocks = {
		"scripts/mods/hud_studio_owo/blocks/owo_player_only_panel",
		"scripts/mods/hud_studio_owo/blocks/owo_near_crosshair",
		"scripts/mods/hud_studio_owo/blocks/owo_ammo",
		"scripts/mods/hud_studio_owo/blocks/owo_blitz_box_below_max",
		"scripts/mods/hud_studio_owo/blocks/owo_player_panel_icons_and_progress_bars",
		"scripts/mods/hud_studio_owo/blocks/owo_ally_icons",
		"hud_studio_blocks/owo_ally_icons_highlight",
		"hud_studio_blocks/owo_hub_player_info",
	},
	functions = {
		{
			body = "-- Always show if hotkey was held\
local hotkey_held = sources.keys and sources.keys.t and sources.keys.t.held\
if hotkey_held then return true end\
\
-- Has Deployable\
local player_alive = given_player_source.state and given_player_source.state.alive\
local deployable_held = player_alive and given_player_source.pocketables and given_player_source.pocketables.deployable_is_held\
\
-- Visibility based on deployable ID\
local deployable_id = tostring(given_player_source and given_player_source.pocketables and given_player_source.pocketables.id)\
--     Medical crate\
--     Show if teammates are missing the amount it can heal (not accounting for Field Improv corruption)\
--     by default, that's 500, but I like setting the threshold to around 400\
if (deployable_id == \"medical_crate_pocketable\") then\
    local allied_missing_health = 0\
    -- Check each team member to find total missing hp\
    for ally_iterator = 1, 4 do\
        local player = sources[\"player_\"..tostring(ally_iterator)]\
        -- If alive and not bot, add missing health to tracker\
        if player and player.state and (player.state.alive) and (player.state.bot  == 0) then\
           local player_missing_health = 0\
            if player.status then\
                player_missing_health = player.status.health_max - player.status.health\
            end\
            allied_missing_health = allied_missing_health + player_missing_health\
        end\
    end\
    -- show if missing\
    if allied_missing_health >= state.team_threshold_health_missing then return true end\
--      Ammo Crate\
--      Show if at least 2 teammates <20% or at least 3 <50%\
elseif (deployable_id == \"ammo_cache_pocketable\") then\
    --     400% by default. Not accounting for Havoc\
    local ammo_crate_restore_percentage = 400\
    local players_real_low = 0\
    local players_half_ammo = 0\
    -- Check each team member to find total missing ammo\
    for ally_iterator = 1, 4 do\
        local player = sources[\"player_\"..tostring(ally_iterator)]\
        -- If alive, not bot, and uses ammo, add missing ammo to tracker\
        if player and (player.state and player.state.alive and (player.state.bot == 0)) and (player.equipment and player.ranged_uses_ammo) then\
           if (player.ammo_reserve_percent <= 50) then\
              players_half_ammo = players_half_ammo + 1\
              if (player.ammo_reserve_percent <= state.team_threshold_ammo_real_low) then\
                  players_real_low = players_real_low + 1\
              end\
           end\
        end\
    end\
    -- Show if missing enough ammo\
    if (players_half_ammo >= state.team_number_of_players_ammo_half) or (players_real_low >= state.team_number_of_players_ammo_real_low) then\
        return true\
    end\
end\
\
-- If not returned true by this point, it must be false\
return false",
			exported = true,
			name = "check_deployable_visibility",
			params = {
				{
					name = "given_player_source",
					type = "any",
				},
			},
			returns = {
				{
					description = "visible",
					type = "boolean",
				},
			},
			setup = "",
		},
		{
			body = "-- Exit if no stimm held\
if not (given_player_source and given_player_source.stimms and given_player_source.stimms.held ) then\
    return nil\
end\
\
local vanilla_stimm_color = given_player_source.stimms.held_color or { 255, 255, 255, 255 }\
color = vanilla_stimm_color\
\
-- Uses color from RecolorStimms. Defaults to vanilla\
if state.RecolorStimms then\
    local held_stimm_id = given_player_source.stimms.id\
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
\
return color\
",
			exported = true,
			name = "get_stim_color",
			params = {
				{
					name = "given_player_source",
					type = "any",
				},
			},
			returns = {
				{
					description = "color",
					type = "table",
				},
			},
			setup = "",
		},
		{
			body = "-- Hotkey Override On Demand\
local held_hotkey = sources.keys and sources.keys.t and sources.keys.t.held\
if (held_hotkey and held_hotkey ~= 0) then return true end\
\
-- Checks if Player has Stimm\
local player_alive = given_player_source and given_player_source.state and given_player_source.state.alive\
local player_has_stimm = player_alive and given_player_source.stimms and given_player_source.stimms.held\
\
-- Player status charges (gets disabled or dies)\
local player_disabled = given_player_source.state and given_player_source.state.disabled\
if player_disabled then return true end\
local player_alive_changed = anim.changed(state, \"stimm_icon_appear_if_ally_on_last_wound_visible_4\", player_alive)\
if player_alive_changed then return true end\
\
-- This player has heal stimm and any teammate is on their last wound\
local player_has_heal_stimm = player_has_stimm and (given_player_source.stimms.id == \"syringe_corruption_pocketable\")\
if (player_has_heal_stimm) and vars.teammate_on_last_wound then\
    return true\
end\
\
return false",
			exported = true,
			name = "check_stim_visibility",
			params = {
				{
					name = "given_player_source",
					type = "any",
				},
			},
			returns = {
				{
					description = "visible",
					type = "boolean",
				},
			},
			setup = "",
		},
		{
			body = "if has_2nd_ability then\
    -- Futureproofing\
    if vars.shift_left_if_empty_space and not uses_ammo then\
        return {-35 + 10, 0}\
    else\
        return {10, 0}\
    end\
else\
    -- Sister with ability and no 2nd ability. Shift left to fill gap.\
    if vars.shift_left_if_empty_space then\
        if (not has_blitz) and (not uses_ammo) then\
            return {-35 + -30, 0}\
        elseif has_blitz and uses_ammo then\
            return {0, 0}\
        else\
            return {-30, 0}\
        end\
    else\
        -- Normal people\
        return {0, 0}\
    end\
end",
			exported = true,
			name = "shift_for_2nd_ability_and_ammo",
			params = {
				{
					description = "From vars. If equipped a 2nd ability",
					name = "has_2nd_ability",
					type = "boolean",
				},
				{
					description = "From vars. If a blitz is equipped",
					name = "has_blitz",
					type = "boolean",
				},
				{
					description = "From vars. If the ranged weapon equipped uses ammo.",
					name = "uses_ammo",
					type = "boolean",
				},
			},
			returns = {
				{
					description = "shift values",
					type = "table",
				},
			},
			setup = "",
		},
		{
			body = "if has_blitz then\
    if has_ability then\
        return {0, 0}\
    else\
        return {-58, 0}\
    end\
else\
    -- If no blitz, then check for 2nd ability\
    if vars.shift_left_if_empty_space then\
        if has_2nd_ability and has_ability then\
            return {0, 0}\
        elseif (not has_2nd_ability and not has_ability) then\
            return {-110, 0}\
        else\
            return {-58, 0}\
        end\
    else\
        return {0, 0}\
    end\
end",
			exported = true,
			name = "shift_left_for_abilities",
			params = {
				{
					description = "If second ability is equipped.",
					name = "has_2nd_ability",
					type = "boolean",
				},
				{
					description = "If blitz is equipped.",
					name = "has_blitz",
					type = "boolean",
				},
				{
					description = "If ability is equipped.",
					name = "has_ability",
					type = "boolean",
				},
			},
			returns = {
				{
					description = "shift",
					type = "table",
				},
			},
			setup = "",
		},
		{
			body = "    local ally_is_last_wound = false\
    local ally_iterator = 1\
    while (not ally_is_last_wound) and (ally_iterator <= 4) do\
        local current_ally = sources[\"player_\"..tostring(ally_iterator)]\
        -- Member of squad is alive and not a bot\
        if (current_ally and current_ally.state and ((not current_ally.state.bot) and current_ally.state.alive)) and\
        (current_ally and current_ally.status and current_ally.status.wounds) then\
            -- If ally is on 1 wound\
            if (tonumber(current_ally.status.wounds) == 1) then\
              return true\
            end\
        end\
        ally_iterator = ally_iterator + 1\
    end",
			exported = true,
			name = "check_if_a_teammate_is_on_their_last_wound",
			params = {},
			rate = "data",
			returns = {
				{
					type = "boolean",
				},
			},
			setup = "",
			shared = true,
		},
		{
			body = "if not vars.shift_left_if_empty_space then\
    return {0, 0}\
end\
\
local shift_left_amount = 0\
if not uses_ammo then\
    shift_left_amount = shift_left_amount - 35\
end\
\
if not has_ability then\
    shift_left_amount = shift_left_amount - 30\
end\
\
if (not has_2nd_ability) and (not has_blitz) then\
    shift_left_amount = shift_left_amount - 30\
elseif (has_2nd_ability and has_ability) then\
    shift_left_amount = shift_left_amount + 10\
end\
\
return {shift_left_amount, 0}",
			exported = true,
			name = "shift_left_for_both_abilities_and_ammo",
			params = {
				{
					description = "From vars. If equipped a ability",
					name = "has_ability",
					type = "boolean",
				},
				{
					description = "From vars. If equipped a 2nd ability",
					name = "has_2nd_ability",
					type = "boolean",
				},
				{
					description = "From vars. If a blitz is equipped",
					name = "has_blitz",
					type = "boolean",
				},
				{
					description = "From vars. If the ranged weapon equipped uses ammo.",
					name = "uses_ammo",
					type = "boolean",
				},
			},
			returns = {
				{
					description = "Shift value pair",
					type = "number[]",
				},
			},
			setup = "",
		},
		{
			body = "if sources.player_1 then\
    -- Heal Stimm\
    if sources.player_1.stimms and sources.player_1.stimms.stimm_is_equipped and (sources.player_1.stimms.id == \"syringe_corruption_pocketable\") then\
        return true\
    end\
    \
    -- Medipack\
    if sources.player_1.pocketables and sources.player_1.pocketables.deployable_is_equipped and (sources.player_1.pocketables.id == \"medical_crate_pocketable\") then\
        return true\
    end\
end\
return false",
			exported = true,
			name = "player_1_is_holding_heal",
			params = {},
			rate = "data",
			returns = {
				{
					description = "Is holding healing item",
					type = "boolean",
				},
			},
			setup = "",
			shared = true,
		},
		{
			body = "if given_player_source.state then\
    -- I didn't see a way to get player state as a string directly\
    -- So here's this ugly elif chain\
    -- I am certain there's a better way but I uh, how you say, don't give shit\
    if given_player_source.state.grabbed then\
        return \"grabbed\"\
    elseif given_player_source.state.consumed then\
        return \"consumed\"\
    elseif given_player_source.state.mutant_charged then\
        return \"mutant_charged\"\
    elseif given_player_source.state.netted then\
        return \"netted\"\
    elseif given_player_source.state.pounced then\
        retrun \"pounced\"\
    elseif given_player_source.state.warp_grabbed then\
        return \"warp_grabbed\"\
    elseif given_player_source.state.hogtied then\
        return \"hogtied\"\
    elseif given_player_source.state.being_revived then\
        return \"being_revived\"\
    elseif given_player_source.state.requires_help then\
        return \"requires_help\"\
    end\
end\
",
			exported = true,
			name = "get_given_player_state_as_string",
			params = {
				{
					description = "The player from sources",
					name = "given_player_source",
					type = "table",
				},
			},
			returns = {
				{
					description = "state_name",
					type = "string",
				},
			},
			setup = "",
		},
		{
			body = "if vars.shift_left_if_empty_space then\
    local shift_for_abilties = workspace.shift_left_for_abilities(has_2nd_ability, has_blitz, has_ability)\
    if not has_keystone then\
        return {shift_for_abilties[1] - 50, shift_for_abilties[2]}\
    else\
        return shift_for_abilties\
    end\
end\
\
return {0, 0}",
			exported = true,
			name = "shift_left_for_abilities_and_keystone",
			params = {
				{
					description = "If second ability is equipped.",
					name = "has_2nd_ability",
					type = "boolean",
				},
				{
					description = "If blitz is equipped.",
					name = "has_blitz",
					type = "boolean",
				},
				{
					description = "If ability is equipped.",
					name = "has_ability",
					type = "boolean",
				},
				{
					description = "If first keystone is equipped.",
					name = "has_keystone",
					type = "boolean",
				},
			},
			returns = {
				{
					description = "Shift number pair",
					type = "table",
				},
			},
			setup = "",
		},
	},
	generated_by = "hud_studio",
	label = "HUD Studio - Opposition within Oligarchy, Hussies Under Duress (OwO HUD)",
}