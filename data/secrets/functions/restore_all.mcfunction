
data remove storage secrets:db collected


kill @e[type=minecraft:item_display,tag=secret_visual]
kill @e[type=minecraft:interaction,tag=secret_hitbox]


execute as @e[type=minecraft:marker,tag=secret_anchor] at @s run function secrets:restore_single

tellraw @a {"text":"[Секреты] Все секретные предметы на карте восстановлены!","color":"aqua"}
