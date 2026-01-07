extends Control

@onready var enemies_passed_count: Label = %EnemiesPassedCount
@onready var enemies_killed_count: Label = %EnemiesKilledCount
@onready var tower_level_count: Label = %TowerLevelCount
@onready var tower_exp_count: Label = %TowerExpCount
@onready var game_over_label: Label = %GameOverLabel



func update_label(label:int, value: int) -> void:
	print("update label: " + GlobalScript.HUD_LABELS.keys()[label]+" value")
	match label:
		GlobalScript.HUD_LABELS.enemies_passed_count:
			enemies_passed_count.text = str(int(enemies_passed_count.text) + value)

		GlobalScript.HUD_LABELS.enemies_killed_count:
			enemies_killed_count.text = str(int(enemies_killed_count.text) + value)

		GlobalScript.HUD_LABELS.tower_level_count:
			tower_level_count.text = str(int(tower_level_count.text) + value)

		GlobalScript.HUD_LABELS.tower_exp_count:
			tower_exp_count.text = str(int(tower_exp_count.text) + value)

func toggle_game_over_label_visibility(is_visible : bool):
	game_over_label.visible = is_visible

func _on_enemy_spawn_signal_enemy_killed_count_update() -> void:
	update_label(GlobalScript.HUD_LABELS.enemies_killed_count, 1)
