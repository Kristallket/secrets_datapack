scoreboard players operation #temp SecretValue = @s Points

execute if entity @s[team=red] run scoreboard players operation Красные TeamPoints += #temp SecretValue
execute if entity @s[team=blue] run scoreboard players operation Синие TeamPoints += #temp SecretValue
execute if entity @s[team=green] run scoreboard players operation Зелёные TeamPoints += #temp SecretValue
execute if entity @s[team=yellow] run scoreboard players operation Жёлтые TeamPoints += #temp SecretValue
execute if entity @s[team=aqua] run scoreboard players operation Голубые TeamPoints += #temp SecretValue
execute if entity @s[team=light_purple] run scoreboard players operation Розовые TeamPoints += #temp SecretValue
