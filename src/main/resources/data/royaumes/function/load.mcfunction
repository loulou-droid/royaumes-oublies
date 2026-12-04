scoreboard objectives add ro_use minecraft.used:minecraft.warped_fungus_on_a_stick
scoreboard objectives add ro_timer dummy
scoreboard objectives add ro_stun dummy
scoreboard objectives add ro_cd dummy
scoreboard objectives add ro_tmp dummy
scoreboard objectives add ro_away dummy
scoreboard players set #2 ro_tmp 2
bossbar add royaumes:cendrarch {translate:"bar.royaumes.cendrarch",fallback:"Cendrarch, the Sylvan Blaze",color:"gold",bold:true}
bossbar set royaumes:cendrarch name {translate:"bar.royaumes.cendrarch",fallback:"Cendrarch, the Sylvan Blaze",color:"gold",bold:true}
bossbar set royaumes:cendrarch color red
bossbar set royaumes:cendrarch style notched_10
bossbar set royaumes:cendrarch max 400
bossbar add royaumes:givrelame {translate:"bar.royaumes.givrelame",fallback:"Givrelame, the Frozen Queen",color:"aqua",bold:true}
bossbar set royaumes:givrelame name {translate:"bar.royaumes.givrelame",fallback:"Givrelame, the Frozen Queen",color:"aqua",bold:true}
bossbar set royaumes:givrelame color blue
bossbar set royaumes:givrelame style notched_10
bossbar set royaumes:givrelame max 500
