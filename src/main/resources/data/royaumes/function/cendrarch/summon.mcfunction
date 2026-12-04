summon minecraft:wither_skeleton ~ ~ ~ {Tags:["ro_boss","ro_cendrarch","ro_new"],CustomName:{translate:"boss.royaumes.cendrarch",fallback:"Cendrarch",color:"gold",bold:true},CustomNameVisible:0b,PersistenceRequired:1b,DeathLootTable:"royaumes:entities/cendrarch"}
execute as @e[type=minecraft:wither_skeleton,tag=ro_new] run function royaumes:cendrarch/setup
