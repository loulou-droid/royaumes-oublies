scoreboard players set @s ro_use 0
execute unless items entity @s weapon.mainhand minecraft:warped_fungus_on_a_stick[minecraft:item_model="royaumes:seal_cendrarch"] unless items entity @s weapon.mainhand minecraft:warped_fungus_on_a_stick[minecraft:item_model="royaumes:seal_givrelame"] run return 0
execute unless dimension minecraft:overworld run return run title @s actionbar {translate:"msg.royaumes.seal.wrongdim",fallback:"The seal stays silent here: use it in the Overworld.",color:"gray"}
execute if entity @e[tag=ro_boss] run return run title @s actionbar {translate:"msg.royaumes.seal.busy",fallback:"A guardian is already awake.",color:"gray"}
execute if items entity @s weapon.mainhand minecraft:warped_fungus_on_a_stick[minecraft:item_model="royaumes:seal_cendrarch"] run return run function royaumes:seal/cendrarch
execute if items entity @s weapon.mainhand minecraft:warped_fungus_on_a_stick[minecraft:item_model="royaumes:seal_givrelame"] run return run function royaumes:seal/givrelame
