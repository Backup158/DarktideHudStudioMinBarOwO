# 1.5.0 - 2027-01-01
*I'll update the docs... eventually.*
## New
- Blitz Box (Below Max)
    - When playing as Sister Novitiate, it will show the amount of ability uses available
        - This is shown as primary, then secondary
        - I've labelled the secondary ability with a lightning bolt, since I view it as the blitz
        - Appears when
            - Hotkey is held
            - Flashes upon ability usage
        - Secondary count is shifted up when only the secondary ability is equipped; edit the variable to disable this
- Player Only Panel
    - When playing as Sister Novitiate, the ability charge bar can show the raw faith value [ODO]
        - The bar still only appears when an ability is about to be ready
        - It will also briefly unhide itself when you use faith and are now below 50 (configurable in Mod Options)
    - Unkillable indicator
        - Orange skull over the middle of the health bar
        - When unkillable, the icon shows up as a standalone
    - Toughness Regen Blocked indicator
        - Orange arrows overlayed the toughness bar
        - When affected, the overlay and the actual toughness bar appear
- Player Hub Panel
    - Now shifts things to close the empty space if an ability slot is unused. This can be disabled in a variable, to work like as it did before (with the gaps)
    - Has a keystone icon.
- Ally Icon Highlight
    - Needs help indicator has been expanded
        - No longer force hidden by default. It's now controlled by a conditional variable. By default, variable is off; edit it to show this (since it's similar to using Better Downed Icons)
        - Now uses varying icons and colors instead of only the exclamation point.
            - Red: 
                - Generic danger (!)
                - Warp Grabbed (Auric skull icon, with the horns and stuff)
                - Pounced (Hunting Grounds icon)
                - Netted (Smiter icon, the melee boom thing)
            - Faded Purple, corrupting but takes some effort to dislodge: 
                - Consumed (Nurgle icon)
            - Faded White, good to know but doesn't require immediate attention:
                - Grabbed (Fist icon)
                - Mutant charged (Fist icon)
                - Being revived (Hand icon)
            - Faded Black
                - Hogtied (Skull icon)
        - Also comes with a background shadow
    - Shows 2nd ability icon and count [ODO]
    - Shows gilded health as an overlaid bar on top of the health bar detail [ODO]
    - Shows Unkillable indicator
        - Orange skull over the middle of the health bar
        - Player name also appears
    - Shows toughness regen blocked indicator
        - Orange claw scratches over the toughness icon
        - Shows toughness icon while active
    - Can choose to allow shifting icons if something is empty (ammo, blitz, etc.) to avoid having blank space
        - Ex. A Psyker with a staff will not have ammo appear, so that area is left blank when force shown
        - Does not shift by default; change in the variables
        - In this case, I think it's better to keep things aligned so it's immediately clear what's available
    - Shows current Havoc rank in the name while on the Mourningstar
## Changed
- Player Only Panel
    - Peril is no longer Psyker only
    - Health bar and details also appear when you pull out a heal stimm or med crate
- Near Crosshair
    - Peril is no longer Psyker only
- Ally Icon Highlight
    - Ammo color is now dark red on empty
    - Health icon
        - Now only appears if alive
        - Color for 15-25% health is now a darker orange, to distinguish it from 25-50%
    - Health icon and details also appear when you pull out a heal stimm or med crate
    - Combined toughness icon and toughness break for simplicity, which means the toughness icon will linger
    - Toughness icon now also appears when toughness regen is blocked
    - BDI at home now appears below last wound.
    - Hub overlay can now be disabled with a variable
        - This structure looks kinda shit. Player Hub Panel looks better IMO. I'll leave this here, but am deprecating it.
        - Widened weapon icons to make the proportions better,
- Ammo
    - Melee Special icon now also appears when recharging from 90-100%, then disappears when full
## Fixed
- Heal Stimm indicator
    - I don't think that actually worked before
    - But refactoring it ended up making it work (and it should be more efficient now)
- Med crate indicator never worked
    - It was checking for `med_crate_pocketable` instead of `medical_crate_pocketable`
    - I'm going to cry

TODO 
gilded health cond for self health inc
health icon alive vs dead. dead (rescue) don't need it

## Changed
- Certain values can now be controlled in the Mod Options menu
    - Ally Icons: Health icon appearing when player is low. Before it was hard-coded to 100.
    - Deployable Medipack: Before it would only appear if your team was missing 500 health. Now you can adjust that value (and by default, it's 400 since it wasn't showing as often as I wanted to during matches)
    - Deployable Ammo Crate: Before it would only appear if >= 3 players were half ammo, or if >= 2 players were <= 20% ammo. Now all of those numbers are adjustable.
- Ally Icons - Player State warning 
    - Enabled by default now. BDI showed up more often than I liked
    - This uses the enemy's portrait icon, or a generic ! otherwise. Readability is a bit iffy, so this is up for change.

# 1.4.0 - 2026-11-01
## New
- Ally Icons Highlight
    - Alternative setup for Ally Icons. Essentially the same, but I think it's different enough that having both options is good
    - [Hub Only] Portrait and [ODO] Weapon loadout
    - The bottom row is rearranged to be a bit roomier
- Hub Player Info
    - A standalone version of the portrait from Ally Icons Highlight.
    - Easier to add into the old one or on its own for your player panel.
- Preview screenshots for my blocks
## Changes
- Many HUD Studio versions came out between this and my previous version. Some things behind the scenes were migrated, specifically what, I don't even know.
- Ally Icon Blitz display supports more cases
    - When playing as a Psyker and it's not rechargable, shows the blitz icon (which is a skull with stuff).
    - It'll appear and be yellow when shown OD. The empty space felt a bit weird when everything is so close.
- Ally Icon Blitz color is orange when at 1 instead of dark yellow. It was hard to make out.
## Fix
- Stimm logic check was failing for allies on last wound

# 1.3.1 - 2026-10-10
## Fix
- Ally Panel and Player Panel Stimms were not checking player_4 for low health

# 1.3.0 - 2026-10-09
## New
- Ally Panel
    - [ODO] Account name is now available without State Your Name
    - Names use player slot color
    - Stimm color uses values from RecolorStimms if installed
    - Last Wound indicator over health icon
- Player Panel
    - Added missing corruption bar...
    - Stim and Pocketable are enabled now
        - Using conditions from Ally Panel
        - (Description will describe it here first)
        - Resized to stack next to ability
        - Stimm color uses values from RecolorStimms if installed
    - Toughness bar background color turns red when breaking
## Change
- Player Panel
    - Reduced default opacity of Stamina color
        - Background is the same
        - I had it like this before I made this HUD so I'm comfortable with it
    - Toughness color is now a gradient
        - Normal is normal
        - Yellow above 100%, 100%-110% is not as yellow
- Blitz Bar
    - Last charges only appear on wield/inspect if the max count is > 1
        - If there's only 1, I don't need a number to know the one in my hand is the one
        - Wow!
    - Good fight!
- Ammo
    - Darkens at 0%
- Ally Panel
    - Default status icon is an exclamation point instead of helping
    - Name appears with health and toughness
    - Health < 100 only appears if corruption > 50%
    - Stimm now fades out quickly instead of disappearing immediately
    - Blitz icon is yellow until it's empty, where it's red (but not the deep red)
    - Toughness broken now longers for 0.5s
## Fix
- Ally check being interfered with when changing player source
    - It was originally checking player 1, 2, 3, 4
    - When importing as new player source, it would change 2 to 3 (or whatever), so that check would end up being 1, 3, 3, 4
    - Now it does the same check but written differently so it doesn't get replaced
- Player panels only appear in Mission/Training

# 1.2.2 - 2026-10-08
## Changed
- Ally Panel
    - Toughness break also needs not downed
    - Spaced out blitz and ability to reduce overlapping with health
    - Default opacity from 0.5 to 0.8
    - Default ability is the real picture
    - Global fade out of 0.25
## Fix
- Ally Panel
    - Opacity for downed was swapped for health

# 1.2.1 - 2026-10-07
## New
- Ally Panel
    - Stim/Crate conditions
        - Show if disabled
        - Show if just died
        - Heal Stimm - Show if someone is on their last wound
        - Med crate - Show if team is missing 500 hp
        - Ammo crate - Show if team is low
    - Shows health if disabled
    - Shows health bar if downed (darker and more translucent)
    - Player name includes True Level
## Fix
- Ally Panel
    - Can now be added set for each player

# 1.2.0_beta - 2026-10-06
## New
- Ally Panel
    - Contextual color-coded icons with details revealed on demand
    - Not complete but I'll share it anyways
- AML support
## Fix
- Both player panels were appearing in the Mourningstar

# 1.1.0 - 2026-10-04
## New
- Player Panel Icons and Progress
    - Contextual color-coded icons for ability, stamina, health, and armor
    - Progress bars for ability timer, Stimm timer as Hives Cum, and Peril
    - Default position overlaps with Blitz. Move one of them over if you use these.
## Fix
- Didn't actually upload the last fix lol

# 1.0.1 - 2026-10-04
## Fix
- Incorrect % conditions for
    - Ability Progress
    - Health
- Tags for player panel: health, toughness, ability, peril
- Missing metadata

# 1.0.0 - 2026-10-04
Initial release