scoreboard players add #NextID SecretID 1
scoreboard players operation @s SecretID = #NextID SecretID

summon minecraft:item_display ~ ~0.4 ~ {Tags:["secret_visual","secret_restoring"],item:{id:"minecraft:player_head",Count:1b,tag:{SkullOwner:{Id:[I;1,1,1,1],Properties:{textures:[{Value:""}]}}}},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.8f,0.8f,0.8f]}}
summon minecraft:interaction ~ ~ ~ {Tags:["secret_hitbox","secret_restoring"],width:0.7f,height:0.7f}

data modify entity @e[type=minecraft:item_display,tag=secret_restoring,limit=1] item.tag.SkullOwner set from entity @s data.SkullOwner
scoreboard players operation @e[type=minecraft:interaction,tag=secret_restoring,limit=1] SecretValue = @s SecretValue
scoreboard players operation @e[type=minecraft:interaction,tag=secret_restoring,limit=1] SecretID = @s SecretID

tag @e[tag=secret_restoring] remove secret_restoring
