#
# Desc: Adds the Nether blocks a player mined since the last update to their total and the server total (!total).
# Called by: tunnel_tracker:loop, as each online player
#
# Statistics only change while a player is online, so updating online players is enough.
# The statistics don't say where a block was mined, so only increases seen while the player is in the
# Nether are added. Keep the block list in step with load.mcfunction.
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
scoreboard players add @s tt_Gravel 0
scoreboard players add @s tt_NetherGoldOre 0
scoreboard players add @s tt_QuartzOre 0
scoreboard players add @s tt_AncientDebris 0
scoreboard players add @s tt_Glowstone 0
scoreboard players add @s tt_Total 0

# First update for this player: what the block objectives counted before this datapack can't be
# split by world anymore, so it is added once, wherever they are now. Gravel is left out of that
# catch-up because it is also mined in the Overworld; from now on only Nether gravel counts.
scoreboard players set #first tt_calc 0
execute unless score @s tt_last matches -2147483648.. run scoreboard players set #first tt_calc 1
execute if score #first tt_calc matches 1 run scoreboard players operation @s tt_last = @s tt_Total
execute if score #first tt_calc matches 1 run scoreboard players operation @s tt_last += @s tt_Gravel

scoreboard players operation @s tt_calc = @s tt_Netherrack
scoreboard players operation @s tt_calc += @s tt_CrimsonNylium
scoreboard players operation @s tt_calc += @s tt_WarpedNylium
scoreboard players operation @s tt_calc += @s tt_Basalt
scoreboard players operation @s tt_calc += @s tt_Blackstone
scoreboard players operation @s tt_calc += @s tt_SoulSand
scoreboard players operation @s tt_calc += @s tt_SoulSoil
scoreboard players operation @s tt_calc += @s tt_Magma
scoreboard players operation @s tt_calc += @s tt_Gravel
scoreboard players operation @s tt_calc += @s tt_NetherGoldOre
scoreboard players operation @s tt_calc += @s tt_QuartzOre
scoreboard players operation @s tt_calc += @s tt_AncientDebris
scoreboard players operation @s tt_calc += @s tt_Glowstone

# What changed since the last update. tt_last always moves on, so mining outside the Nether is skipped
# for good instead of being added later.
scoreboard players operation #delta tt_calc = @s tt_calc
scoreboard players operation #delta tt_calc -= @s tt_last
scoreboard players operation @s tt_last = @s tt_calc

# Only count it if the player is in the Nether (except the one-time catch-up above)
execute if score #first tt_calc matches 0 at @s unless dimension minecraft:the_nether run scoreboard players set #delta tt_calc 0
scoreboard players operation @s tt_Total += #delta tt_calc
scoreboard players operation !total tt_Total += #delta tt_calc
