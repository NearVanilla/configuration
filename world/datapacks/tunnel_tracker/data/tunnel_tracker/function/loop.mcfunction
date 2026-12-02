#
# Desc: Runs every 10 ticks: adds up each online player's blocks and handles /trigger tunnel
#

execute as @a run function tunnel_tracker:update_player
# Keep the spacer level with the total so it stays directly under it
scoreboard players operation !zline tt_Total = !total tt_Total

# Show the sidebar by default: once per player, the first time they are seen
execute as @a[tag=!tt_seen] run function tunnel_tracker:first_seen

scoreboard players enable @a tunnel
# Any non-zero value toggles, so "/trigger tunnel set -1" cannot leave the toggle stuck
execute as @a[scores={tunnel=1..}] run function tunnel_tracker:toggle
execute as @a[scores={tunnel=..-1}] run function tunnel_tracker:toggle

schedule function tunnel_tracker:loop 10t replace
