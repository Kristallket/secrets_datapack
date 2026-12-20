# 1. Плавное вращение голов (раз в 2 тика снижает сетевой трафик в 2 раза при той же плавности)
scoreboard players add #Secrets TickTimer 1
execute if score #Secrets TickTimer matches 2.. as @e[type=minecraft:item_display,tag=secret_visual] at @s run tp @s ~ ~ ~ ~4 ~
execute if score #Secrets TickTimer matches 2.. run scoreboard players set #Secrets TickTimer 0

# 2. Проверка клика ПКМ по секретке (оставляем каждый тик для мгновенного отклика)
execute as @e[type=minecraft:interaction,tag=secret_hitbox] if data entity @s interaction run function secrets:route_click

# 3. Пересчёт командных очков строго 1 раз в секунду (только если турнирный датапак отключён)
scoreboard players add #Secrets SecondTimer 1
execute if score #Secrets SecondTimer matches 20.. unless score #Game Timer matches 0.. run function secrets:update_teams
execute if score #Secrets SecondTimer matches 20.. run scoreboard players set #Secrets SecondTimer 0
