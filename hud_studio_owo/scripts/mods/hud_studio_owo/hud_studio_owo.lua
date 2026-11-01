local mod = get_mod("hud_studio_owo")

-- registering after all mods have loaded ensures that load order does not matter.
mod.on_all_mods_loaded = function()

  -- grab the HUD Studio handle with get_mod
  local hud_studio = get_mod("hud_studio")

  -- throw an error if it is not found (it must be installed by the end user) and exit
  if not hud_studio then
    mod:error("Error at block registration: HUD Studio is not installed.")
    return
  end

  -- Registers all blocks dynamically
  local blocks = hud_studio and hud_studio.register_blocks and mod:io_dofile("hud_studio_owo/hud_studio_blocks/hud_studio_blocks")
	if blocks then
		hud_studio.register_blocks(mod, blocks)
	end
end