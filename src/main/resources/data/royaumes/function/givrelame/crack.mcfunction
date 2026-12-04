scoreboard players set @s ro_stun 200
scoreboard players set @s ro_cd 400
tag @s add ro_stunned
effect clear @s minecraft:resistance
particle minecraft:snowflake ~ ~1 ~ 0.6 1 0.6 0.1 60
playsound minecraft:block.glass.break hostile @a[distance=..40] ~ ~ ~ 2 0.6
title @a[distance=..40] actionbar {translate:"msg.royaumes.givrelame.crack",fallback:"Givrelame's ice armor cracks!",color:"gold"}
