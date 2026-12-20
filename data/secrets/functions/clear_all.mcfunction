kill @e[type=minecraft:marker,tag=secret_receipt]

kill @e[type=minecraft:item_display,tag=secret_visual]
kill @e[type=minecraft:interaction,tag=secret_hitbox]
kill @e[type=minecraft:marker,tag=secret_anchor]

tellraw @a {"text":"[Секреты] Все секретные предметы и точки их спавна полностью удалены.","color":"red"}
