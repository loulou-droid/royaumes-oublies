scoreboard players add @s ro_timer 1
particle minecraft:snowflake ~ ~0.1 ~ 1.2 0 1.2 0.01 6
execute if score @s ro_timer matches 1 run playsound minecraft:block.powder_snow.step hostile @a[distance=..20] ~ ~ ~ 1.5 0.6
execute if score @s ro_timer matches 20.. run function royaumes:givrelame/shard_hit
