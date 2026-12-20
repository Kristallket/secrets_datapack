scoreboard objectives add Points dummy "Личные очки"
scoreboard objectives add TeamPoints dummy "Очки команд"
scoreboard objectives add SecretValue dummy
scoreboard objectives add SecretID dummy
scoreboard objectives add PlayerSecretCheck dummy

tellraw @a {"text":"[Секреты] Модуль секретных предметов (индивидуальный сбор) загружен!","color":"aqua"}
