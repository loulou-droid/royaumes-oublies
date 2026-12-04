summon minecraft:witch ~ ~ ~ {Tags:["ro_boss","ro_givrelame","ro_new"],CustomName:{translate:"boss.royaumes.givrelame",fallback:"Givrelame",color:"aqua",bold:true},CustomNameVisible:0b,PersistenceRequired:1b,DeathLootTable:"royaumes:entities/givrelame"}
execute as @e[type=minecraft:witch,tag=ro_new] run function royaumes:givrelame/setup
