# Увеличиваем глобальный счётчик ID для новой точки
scoreboard players add #NextID SecretID 1

# 1. Создаём постоянный маркер точки с Base64-текстурой
execute align xyz positioned ~0.5 ~ ~0.5 run summon minecraft:marker ~ ~ ~ {Tags:["secret_anchor","secret_new"],data:{SkullOwner:{Id:[I;1,1,1,1],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZDVjNmRjMmJiZjUxYzM2Y2ZjNzcxNDU4NWE2YTU2ODNlZjJiMTRkNDdkOGZmNzE0NjU0YTg5M2Y1ZGE2MjIifX19"}]}}}}

# 2. Создаём визуальную голову
execute align xyz positioned ~0.5 ~0.4 ~0.5 run summon minecraft:item_display ~ ~ ~ {Tags:["secret_visual","secret_new"],item:{id:"minecraft:player_head",Count:1b,tag:{SkullOwner:{Id:[I;1,1,1,1],Properties:{textures:[{Value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZDVjNmRjMmJiZjUxYzM2Y2ZjNzcxNDU4NWE2YTU2ODNlZjJiMTRkNDdkOGZmNzE0NjU0YTg5M2Y1ZGE2MjIifX19"}]}}}},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.8f,0.8f,0.8f]}}

# 3. Создаём хитбокс для нажатия ПКМ
execute align xyz positioned ~0.5 ~ ~0.5 run summon minecraft:interaction ~ ~ ~ {Tags:["secret_hitbox","secret_new"],width:0.7f,height:0.7f}

# 4. Записываем стандартные 10 очков и уникальный ID точки
scoreboard players set @e[tag=secret_new] SecretValue 10
scoreboard players operation @e[tag=secret_new] SecretID = #NextID SecretID

tag @e[tag=secret_new] remove secret_new

tellraw @s {"text":"[Секреты] Индивидуальная точка установлена (10 очков).","color":"green"}
