#
# Desc: Turns the sidebar on for a player the first time the tracker sees them.
# Called by: tunnel_tracker:loop, once per player (the tt_seen tag remembers it, also across relogs)
#
# Players who later hide it with /trigger tunnel keep the tag, so it is never forced back on.
# Players on another team (for example BlazeAndCave co-op) are left alone.
#

tag @s add tt_seen
execute if entity @s[team=] run team join tunnel_tracker @s
execute if entity @s[team=tunnel_tracker] run tellraw @s [{"text":"⛏ Nether Tunnel Digging ⛏\n","color":"#BA4F4F","bold":true},{"text":"Nether blocks you mine count towards the tunnel total. Dig in and reach the top of the scoreboard!\n","color":"#EA9090"},{"text":"Run /trigger tunnel to hide or show the scoreboard.","color":"gray"}]
