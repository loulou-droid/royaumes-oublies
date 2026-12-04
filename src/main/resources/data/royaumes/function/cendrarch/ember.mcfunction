scoreboard players add @s ro_timer 1
particle minecraft:flame ~ ~0.1 ~ 1.2 0 1.2 0.01 6
execute if score @s ro_timer matches 1 run playsound minecraft:block.fire.ambient hostile @a[distance=..20] ~ ~ ~ 1 1.5
execute if score @s ro_timer matches 20.. run function royaumes:cendrarch/impact
