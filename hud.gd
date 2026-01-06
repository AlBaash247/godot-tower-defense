extends Control



@onready var enemies_passed_count: Label = %EnemiesPassedCount
@onready var enemies_killed_count: Label = %EnemiesKilledCount
@onready var tower_level_count: Label = %TowerLevelCount
@onready var tower_exp_count: Label = %TowerExpCount


func _ready() -> void:
	print("connecting signal")
	GlobalScript.connect(GlobalScript.MY_SIGNALS_KEYS.keys()[GlobalScript.MY_SIGNALS_KEYS.SIGNAL_KILL_COUNT], update_label)


func update_label(label:int, value: int) -> void:
	print("label: " + GlobalScript.HUD_LABELS.keys()[label])
	match label:
		GlobalScript.HUD_LABELS.enemies_passed_count:
			enemies_passed_count.text = str(int(enemies_passed_count.text) + value)

		GlobalScript.HUD_LABELS.enemies_killed_count:
			enemies_killed_count.text = str(int(enemies_killed_count.text) + value)

		GlobalScript.HUD_LABELS.tower_level_count:
			tower_level_count.text = str(int(tower_level_count.text) + value)

		GlobalScript.HUD_LABELS.tower_exp_count:
			tower_exp_count.text = str(int(tower_exp_count.text) + value)
