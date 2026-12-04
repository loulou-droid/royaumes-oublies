scoreboard players set @s ro_timer 0
playsound minecraft:entity.blaze.shoot hostile @a[distance=..40] ~ ~ ~ 2 0.5
execute as @a[distance=..20,gamemode=!spectator] at @s run function royaumes:cendrarch/mark
