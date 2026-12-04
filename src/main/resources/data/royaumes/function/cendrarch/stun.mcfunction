scoreboard players set @s ro_stun 80
scoreboard players set @s ro_cd 300
tag @s add ro_stunned
effect clear @s minecraft:resistance
effect give @s minecraft:slowness 4 6 true
effect give @s minecraft:weakness 4 3 true
particle minecraft:cloud ~ ~1.5 ~ 0.6 1 0.6 0.05 30
playsound minecraft:block.fire.extinguish hostile @a[distance=..40] ~ ~ ~ 2 0.8
title @a[distance=..40] actionbar {translate:"msg.royaumes.cendrarch.stun",fallback:"Water douses Cendrarch's flames: he is vulnerable!",color:"aqua"}
