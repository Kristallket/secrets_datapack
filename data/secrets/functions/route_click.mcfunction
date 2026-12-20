# @s здесь — это хитбокс, по которому кликнули
tag @s add current_hitbox

# Управление напрямую игроком, который кликнул (внутри collect_process @s будет ИГРОКОМ!)
execute on target run function secrets:collect_process

# Клик на хитбоксе и временный тег
data remove entity @s interaction
tag @s remove current_hitbox
