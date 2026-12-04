tag @s add ro_phase2
attribute @s minecraft:movement_speed base set 0.36
scoreboard players set @s ro_timer 0
particle minecraft:snowflake ~ ~1.5 ~ 1 1 1 0.1 60
playsound minecraft:entity.player.hurt_freeze hostile @a[distance=..48] ~ ~ ~ 2.5 0.6
title @a[distance=..48] actionbar {translate:"msg.royaumes.givrelame.phase2",fallback:"Givrelame unleashes her fury!",color:"white"}
