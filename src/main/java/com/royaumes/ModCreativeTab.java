package com.royaumes;

import net.fabricmc.fabric.api.creativetab.v1.FabricCreativeModeTab;
import net.minecraft.ChatFormatting;
import net.minecraft.core.Registry;
import net.minecraft.core.component.DataComponents;
import net.minecraft.core.registries.BuiltInRegistries;
import net.minecraft.network.chat.Component;
import net.minecraft.network.chat.Style;
import net.minecraft.resources.ResourceKey;
import net.minecraft.world.item.CreativeModeTab;
import net.minecraft.world.item.Item;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.Items;
import net.minecraft.world.item.Rarity;
import net.minecraft.world.item.component.ItemLore;

import java.util.List;

/**
 * Onglet créatif "Les Royaumes Oubliés".
 * Les objets sont des objets vanilla dont les composants (modèle, nom, description)
 * sont identiques à ceux donnés par /function royaumes:give_all et par les loot tables des boss.
 */
public final class ModCreativeTab {
    private ModCreativeTab() {}

    public static final ResourceKey<CreativeModeTab> TAB_KEY = ResourceKey.create(
            BuiltInRegistries.CREATIVE_MODE_TAB.key(), RoyaumesOublies.id("main"));

    private static Component lore(String key, ChatFormatting color) {
        return Component.translatable(key).withStyle(Style.EMPTY.withItalic(false).withColor(color));
    }

    public static ItemStack stack(Item base, String name, ChatFormatting color, Rarity rarity) {
        ItemStack stack = new ItemStack(base);
        String key = "item." + RoyaumesOublies.MOD_ID + "." + name;
        stack.set(DataComponents.ITEM_MODEL, RoyaumesOublies.id(name));
        stack.set(DataComponents.ITEM_NAME, Component.translatable(key).withStyle(color));
        stack.set(DataComponents.LORE, new ItemLore(List.of(
                lore(key + ".lore1", ChatFormatting.GRAY),
                lore(key + ".lore2", ChatFormatting.DARK_GRAY))));
        stack.set(DataComponents.RARITY, rarity);
        stack.set(DataComponents.ENCHANTMENT_GLINT_OVERRIDE, true);
        return stack;
    }

    public static final CreativeModeTab TAB = FabricCreativeModeTab.builder()
            .icon(() -> stack(Items.ECHO_SHARD, "key_braise", ChatFormatting.GOLD, Rarity.EPIC))
            .title(Component.translatable("creativeTab." + RoyaumesOublies.MOD_ID))
            .displayItems((params, output) -> {
                output.accept(stack(Items.WARPED_FUNGUS_ON_A_STICK, "seal_cendrarch", ChatFormatting.GOLD, Rarity.RARE));
                output.accept(stack(Items.WARPED_FUNGUS_ON_A_STICK, "seal_givrelame", ChatFormatting.AQUA, Rarity.RARE));
                output.accept(stack(Items.ECHO_SHARD, "key_braise", ChatFormatting.GOLD, Rarity.EPIC));
                output.accept(stack(Items.ECHO_SHARD, "key_givre", ChatFormatting.AQUA, Rarity.EPIC));
                output.accept(stack(Items.DISC_FRAGMENT_5, "essence_braise", ChatFormatting.RED, Rarity.RARE));
                output.accept(stack(Items.DISC_FRAGMENT_5, "essence_givre", ChatFormatting.AQUA, Rarity.RARE));
            })
            .build();

    public static void register() {
        Registry.register(BuiltInRegistries.CREATIVE_MODE_TAB, TAB_KEY, TAB);
    }
}
