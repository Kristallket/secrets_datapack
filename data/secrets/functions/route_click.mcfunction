# @s здесь — это хитбокс, по которому кликнули
tag @s add current_hitbox

# Передаём управление напрямую игроку, который кликнул (внутри collect_process @s будет ИГРОКОМ!)
execute on target run function secrets:collect_process

# Очищаем клик на хитбоксе и убираем временный тег
data remove entity @s interaction
tag @s remove current_hitbox
