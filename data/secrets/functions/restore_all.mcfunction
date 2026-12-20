# Очищаем всю базу собранных секреток одной командой
data remove storage secrets:db collected

# Удаляем старые визуалы и хитбоксы
kill @e[type=minecraft:item_display,tag=secret_visual]
kill @e[type=minecraft:interaction,tag=secret_hitbox]

# Восстанавливаем все точки на карте
execute as @e[type=minecraft:marker,tag=secret_anchor] at @s run function secrets:restore_single

tellraw @a {"text":"[Секреты] Все секретные предметы на карте восстановлены!","color":"aqua"}
