tag @s add ro_phase2
attribute @s minecraft:movement_speed base set 0.33
scoreboard players set @s ro_timer 0
particle minecraft:lava ~ ~1.5 ~ 1 1 1 0 25
playsound minecraft:entity.ravager.roar hostile @a[distance=..48] ~ ~ ~ 2.5 0.6
title @a[distance=..48] actionbar {translate:"msg.royaumes.cendrarch.phase2",fallback:"Cendrarch ignites!",color:"red"}
