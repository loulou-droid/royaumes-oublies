particle minecraft:snowflake ~ ~0.4 ~ 1.4 0.4 1.4 0.12 50
particle minecraft:cloud ~ ~0.3 ~ 1 0.2 1 0.05 10
playsound minecraft:block.glass.break hostile @a[distance=..30] ~ ~ ~ 1.2 1.2
damage @a[distance=..2.5,gamemode=!spectator] 10 minecraft:magic
effect give @a[distance=..2.5,gamemode=!spectator] minecraft:slowness 3 1 true
kill @s
