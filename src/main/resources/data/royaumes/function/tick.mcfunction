execute as @a[scores={ro_use=1..}] run function royaumes:seal/use
execute as @e[type=minecraft:wither_skeleton,tag=ro_cendrarch] at @s run function royaumes:cendrarch/tick
execute as @e[type=minecraft:witch,tag=ro_givrelame] at @s run function royaumes:givrelame/tick
execute as @e[type=minecraft:marker,tag=ro_ember] at @s run function royaumes:cendrarch/ember
execute as @e[type=minecraft:marker,tag=ro_shard] at @s run function royaumes:givrelame/shard
execute as @e[type=minecraft:marker,tag=ro_ice] at @s run function royaumes:givrelame/ice
execute unless entity @e[type=minecraft:wither_skeleton,tag=ro_cendrarch] run bossbar set royaumes:cendrarch players
execute unless entity @e[type=minecraft:witch,tag=ro_givrelame] run bossbar set royaumes:givrelame players
