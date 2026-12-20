# Начисляем очки игроку (@s)
scoreboard players operation @s Points += #sec_val SecretValue

# Уведомление и эффекты тотема
tellraw @s ["",{"text":"✦ Вы нашли секрет! ","color":"gold","bold":true},{"text":"+","color":"green"},{"score":{"name":"#sec_val","objective":"SecretValue"},"color":"green"},{"text":" очков","color":"green"}]
execute at @e[type=minecraft:interaction,tag=current_hitbox,limit=1] run particle minecraft:totem_of_undying ~ ~0.3 ~ 0.3 0.3 0.3 0.2 40
execute at @e[type=minecraft:interaction,tag=current_hitbox,limit=1] run playsound minecraft:item.totem.use player @s ~ ~ ~ 0.6 1.2

# Создаём квитанцию без ограничений по числу игроков и секреток
execute at @e[type=minecraft:interaction,tag=current_hitbox,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["secret_receipt","new_rec"]}
scoreboard players operation @e[tag=new_rec,limit=1] SecretID = #target_sec SecretID
data modify entity @e[tag=new_rec,limit=1] data.u set from entity @s UUID
tag @e[tag=new_rec] remove new_rec
