attribute @s minecraft:max_health base set 400
attribute @s minecraft:scale base set 1.7
attribute @s minecraft:attack_damage base set 16
attribute @s minecraft:movement_speed base set 0.27

attribute @s minecraft:knockback_resistance base set 1
attribute @s minecraft:follow_range base set 40
execute store result score #n ro_tmp if entity @a[distance=..40,gamemode=!spectator]
execute if score #n ro_tmp matches 2 run attribute @s minecraft:max_health base set 560
execute if score #n ro_tmp matches 3 run attribute @s minecraft:max_health base set 700
execute if score #n ro_tmp matches 4.. run attribute @s minecraft:max_health base set 840
execute store result bossbar royaumes:cendrarch max run attribute @s minecraft:max_health get
effect give @s minecraft:instant_health 1 10 true
effect give @s minecraft:resistance infinite 0 true
scoreboard players set @s ro_timer 0
scoreboard players set @s ro_stun 0
scoreboard players set @s ro_cd 0
scoreboard players set @s ro_away 0
tag @s remove ro_new
title @a[distance=..48] actionbar {translate:"msg.royaumes.cendrarch.awake",fallback:"Cendrarch awakens...",color:"gold"}

playsound minecraft:entity.blaze.death hostile @a[distance=..48] ~ ~ ~ 2 0.5
