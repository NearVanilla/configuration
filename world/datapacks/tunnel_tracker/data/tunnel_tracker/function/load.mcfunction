#
# Desc: Sets up the tunnel tracker. Safe to run again: existing scores are kept.
#
# Mining is counted from the moment these objectives are first created; earlier mining is not included.
#

# Blocks mined, one objective per block (vanilla statistics, updated by the game).
# To count another block, add it here and in update_player.
scoreboard objectives add tt_Netherrack minecraft.mined:minecraft.netherrack "Tunnel: Netherrack Mined"
scoreboard objectives add tt_CrimsonNylium minecraft.mined:minecraft.crimson_nylium "Tunnel: Crimson Nylium Mined"
scoreboard objectives add tt_WarpedNylium minecraft.mined:minecraft.warped_nylium "Tunnel: Warped Nylium Mined"
scoreboard objectives add tt_Basalt minecraft.mined:minecraft.basalt "Tunnel: Basalt Mined"
scoreboard objectives add tt_Blackstone minecraft.mined:minecraft.blackstone "Tunnel: Blackstone Mined"
scoreboard objectives add tt_SoulSand minecraft.mined:minecraft.soul_sand "Tunnel: Soul Sand Mined"
scoreboard objectives add tt_SoulSoil minecraft.mined:minecraft.soul_soil "Tunnel: Soul Soil Mined"
scoreboard objectives add tt_Magma minecraft.mined:minecraft.magma_block "Tunnel: Magma Block Mined"
scoreboard objectives add tt_Gravel minecraft.mined:minecraft.gravel "Tunnel: Gravel Mined"
scoreboard objectives add tt_NetherGoldOre minecraft.mined:minecraft.nether_gold_ore "Tunnel: Nether Gold Ore Mined"
scoreboard objectives add tt_QuartzOre minecraft.mined:minecraft.nether_quartz_ore "Tunnel: Nether Quartz Ore Mined"
scoreboard objectives add tt_AncientDebris minecraft.mined:minecraft.ancient_debris "Tunnel: Ancient Debris Mined"
scoreboard objectives add tt_Glowstone minecraft.mined:minecraft.glowstone "Tunnel: Glowstone Mined"

# Per-player total of the blocks above, mined in the Nether. "modify" also applies the look to an existing objective.
scoreboard objectives add tt_Total dummy "Nether Tunnel Digging"
scoreboard objectives modify tt_Total displayname {"text":"Nether Tunnel Digging","color":"#BA4F4F","bold":true}
scoreboard objectives modify tt_Total numberformat styled {"color":"#FF0059"}

# The server-wide total and a blank spacer under it. The sidebar sorts by score, then by name;
# "!" sorts before any username (and can't be one), so on a tie these two stay at the top, in this
# order. Each is shown with a display name instead of its internal name.
scoreboard players add !total tt_Total 0
scoreboard players display name !total tt_Total {"text":"Total","color":"#EA9090","bold":true}
scoreboard players display numberformat !total tt_Total styled {"color":"#FF0000"}
scoreboard players operation !zline tt_Total = !total tt_Total
scoreboard players display name !zline tt_Total ""
scoreboard players display numberformat !zline tt_Total blank

# Scratch values used while adding up, and each player's block count at the last update
scoreboard objectives add tt_calc dummy
scoreboard objectives add tt_last dummy

# /trigger tunnel shows or hides the sidebar for the player who runs it
scoreboard objectives add tunnel trigger "Toggle the tunnel sidebar"

# The sidebar is shown only to members of this team. White keeps names looking like normal.
team add tunnel_tracker "Tunnel Tracker"
team modify tunnel_tracker color white
team modify tunnel_tracker seeFriendlyInvisibles false
scoreboard objectives setdisplay sidebar.team.white tt_Total

schedule function tunnel_tracker:loop 10t replace
