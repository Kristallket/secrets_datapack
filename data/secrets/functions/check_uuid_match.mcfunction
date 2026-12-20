
data modify storage secrets:temp saved_u set from entity @s data.u

execute store success score #is_diff SecretID run data modify storage secrets:temp saved_u set from storage secrets:temp p_uuid
execute if score #is_diff SecretID matches 0 run scoreboard players set #found SecretID 1
