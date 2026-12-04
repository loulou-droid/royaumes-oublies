execute as @e[tag=ro_boss] run data modify entity @s DeathLootTable set value "minecraft:empty"
kill @e[tag=ro_boss]
kill @e[type=minecraft:marker,tag=ro_ember]
kill @e[type=minecraft:marker,tag=ro_shard]
execute as @e[type=minecraft:marker,tag=ro_ice] at @s run function royaumes:givrelame/melt
