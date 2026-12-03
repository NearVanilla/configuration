#
# Desc: Stops the tracker and removes its sidebar, team and trigger. Keeps the mined scores so
# they can still be read for the announcement. Disable the datapack afterwards, or it sets
# itself up again on the next reload.
#

schedule clear tunnel_tracker:loop
scoreboard objectives setdisplay sidebar.team.white
team remove tunnel_tracker
# Online players lose the tag now; offline players keep a harmless tt_seen tag
tag @a remove tt_seen
scoreboard objectives remove tunnel
scoreboard objectives remove tt_calc
scoreboard objectives remove tt_last
tellraw @s {"text":"Tunnel tracker stopped. The tt_* mined scores and tt_Total are kept.","color":"gray"}
