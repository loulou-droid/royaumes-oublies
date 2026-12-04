particle minecraft:explosion ~ ~0.3 ~ 1 0.2 1 0 4
particle minecraft:flame ~ ~0.3 ~ 1.5 0.3 1.5 0.15 40
playsound minecraft:entity.generic.explode hostile @a[distance=..30] ~ ~ ~ 1.2 1.2
damage @a[distance=..2.5,gamemode=!spectator] 12 minecraft:magic
kill @s
