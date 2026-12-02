#
# Desc: Shows or hides the tunnel sidebar for the player who ran /trigger tunnel
# Called by: tunnel_tracker:loop
#

execute if entity @s[team=tunnel_tracker] run tag @s add tt_leaving

# Leave: hide the sidebar
execute if entity @s[tag=tt_leaving] run team leave @s
execute if entity @s[tag=tt_leaving] run tellraw @s {"text":"Tunnel scoreboard hidden. Run /trigger tunnel to show it again.","color":"gray"}

# Join: only players who are not on another team, so we never pull someone out of one
execute if entity @s[tag=!tt_leaving,team=] run tellraw @s {"text":"Tunnel scoreboard shown. Run /trigger tunnel to hide it.","color":"gold"}
execute if entity @s[tag=!tt_leaving,team=] run team join tunnel_tracker @s
execute if entity @s[tag=!tt_leaving,team=!tunnel_tracker] run tellraw @s {"text":"You are on another team, so the tunnel scoreboard cannot be shown. Leave that team first.","color":"red"}

tag @s remove tt_leaving
scoreboard players set @s tunnel 0
