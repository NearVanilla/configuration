#
# Desc: Recomputes the total for the player running it and adds any new blocks to the server total (!total).
# Called by: tunnel_tracker:loop, as each online player
#
# Statistics only change while a player is online, so updating online players is enough.
# Keep the block list in step with load.mcfunction. tt_Gravel is deliberately not added here.
#

# Unset scores would make the operations below fail, so start them at 0
scoreboard players add @s tt_Netherrack 0
scoreboard players add @s tt_CrimsonNylium 0
scoreboard players add @s tt_WarpedNylium 0
scoreboard players add @s tt_Basalt 0
scoreboard players add @s tt_Blackstone 0
scoreboard players add @s tt_SoulSand 0
scoreboard players add @s tt_SoulSoil 0
scoreboard players add @s tt_Magma 0
scoreboard players add @s tt_NetherGoldOre 0
scoreboard players add @s tt_QuartzOre 0
scoreboard players add @s tt_AncientDebris 0
scoreboard players add @s tt_Glowstone 0
scoreboard players add @s tt_Total 0

scoreboard players operation @s tt_calc = @s tt_Netherrack
scoreboard players operation @s tt_calc += @s tt_CrimsonNylium
scoreboard players operation @s tt_calc += @s tt_WarpedNylium
scoreboard players operation @s tt_calc += @s tt_Basalt
scoreboard players operation @s tt_calc += @s tt_Blackstone
scoreboard players operation @s tt_calc += @s tt_SoulSand
scoreboard players operation @s tt_calc += @s tt_SoulSoil
scoreboard players operation @s tt_calc += @s tt_Magma
scoreboard players operation @s tt_calc += @s tt_NetherGoldOre
scoreboard players operation @s tt_calc += @s tt_QuartzOre
scoreboard players operation @s tt_calc += @s tt_AncientDebris
scoreboard players operation @s tt_calc += @s tt_Glowstone

# Add only what changed since the last update to the server total
scoreboard players operation #delta tt_calc = @s tt_calc
scoreboard players operation #delta tt_calc -= @s tt_Total
scoreboard players operation !total tt_Total += #delta tt_calc

scoreboard players operation @s tt_Total = @s tt_calc
