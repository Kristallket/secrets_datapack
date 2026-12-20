# 1. Находим маркер (anchor) этой секретки и записываем UUID игрока в шаблон
execute at @e[type=minecraft:interaction,tag=current_hitbox,limit=1] run tag @e[type=minecraft:marker,tag=secret_anchor,distance=..1,limit=1] add current_anchor
data modify storage secrets:temp p_uuid set from entity @s UUID

# 2. Копируем список собравших из маркера в хранилище и замеряем длину
data modify storage secrets:temp list set from entity @e[tag=current_anchor,limit=1] data.collected
execute store result score #before SecretID run data get storage secrets:temp list

# 3. Проверяем совпадение UUID игрока со списком через маркер-сравнитель:
# Удаляем из копии списка элемент, если его UUID совпадает с текущим игроком:
data modify storage secrets:temp test_entry.u set from entity @s UUID
# В 1.20.1 единственный способ проверить наличие UUID в списке без макросов — сравнить через маркер:
execute at @e[tag=current_anchor,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["uuid_checker"]}
data modify entity @e[tag=uuid_checker,limit=1] UUID set from entity @s UUID

# Проверяем, есть ли среди маркеров-квитанций маркер с таким же UUID и таким же SecretID:
scoreboard players operation #target_sec SecretID = @e[type=minecraft:interaction,tag=current_hitbox,limit=1] SecretID
scoreboard players set #found SecretID 0

# Сравниваем UUID каждого маркера-квитанции этой секретки с UUID игрока через перезапись
execute as @e[type=minecraft:marker,tag=secret_receipt] if score @s SecretID = #target_sec SecretID run function secrets:check_uuid_match

# Удаляем временные теги и маркер-сравнитель
kill @e[tag=uuid_checker]
tag @e remove current_anchor

# Получаем цену секретки и выдаём результат
scoreboard players operation #sec_val SecretValue = @e[type=minecraft:interaction,tag=current_hitbox,limit=1] SecretValue
execute if score #found SecretID matches 0 run function secrets:give_reward
execute if score #found SecretID matches 1 run tellraw @s {"text":"✖ Вы уже забирали этот секрет!","color":"red"}
