execute store result bossbar royaumes:givrelame value run data get entity @s Health
bossbar set royaumes:givrelame players @a[distance=..48]
particle minecraft:snowflake ~ ~1.5 ~ 0.5 1.2 0.5 0.01 3
execute store result score #hp ro_tmp run data get entity @s Health
execute store result score #half ro_tmp run attribute @s minecraft:max_health get
scoreboard players operation #half ro_tmp /= #2 ro_tmp
execute if score #hp ro_tmp <= #half ro_tmp unless entity @s[tag=ro_phase2] run function royaumes:givrelame/phase2
execute if entity @a[distance=..64,gamemode=!spectator] run scoreboard players set @s ro_away 0
execute unless entity @a[distance=..64,gamemode=!spectator] run scoreboard players add @s ro_away 1
execute if score @s ro_away matches 600.. run function royaumes:boss/despawn
execute if score @s ro_cd matches 1.. run scoreboard players remove @s ro_cd 1

execute if predicate royaumes:on_fire if score @s ro_cd matches 0 run function royaumes:givrelame/crack
execute if score @s ro_stun matches 1.. run scoreboard players remove @s ro_stun 1
execute if score @s ro_stun matches 0 if entity @s[tag=ro_stunned] run function royaumes:givrelame/recover
execute if entity @a[distance=..16,gamemode=!spectator] run scoreboard players add @s ro_timer 1
execute if entity @s[tag=!ro_phase2] if score @s ro_timer matches 110.. run function royaumes:givrelame/volley
execute if entity @s[tag=ro_phase2] if score @s ro_timer matches 70.. run function royaumes:givrelame/volley
