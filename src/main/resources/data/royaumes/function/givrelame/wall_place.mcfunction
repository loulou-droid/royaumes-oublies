fill ~-1 ~ ~-1 ~1 ~2 ~1 minecraft:blue_ice replace minecraft:air
summon minecraft:marker ~ ~ ~ {Tags:["ro_ice"]}
particle minecraft:snowflake ~ ~1 ~ 1.2 1 1.2 0.05 40
playsound minecraft:block.glass.place hostile @a[distance=..30] ~ ~ ~ 1.5 0.7
