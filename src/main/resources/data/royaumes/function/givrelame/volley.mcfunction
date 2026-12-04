scoreboard players set @s ro_timer 0
playsound minecraft:entity.snow_golem.shoot hostile @a[distance=..40] ~ ~ ~ 2 0.6
execute as @a[distance=..20,gamemode=!spectator] at @s run summon minecraft:marker ~ ~ ~ {Tags:["ro_shard"]}
execute store result score #r ro_tmp run time query gametime
scoreboard players operation #r ro_tmp %= #2 ro_tmp
execute if score #r ro_tmp matches 0 run function royaumes:givrelame/wall
