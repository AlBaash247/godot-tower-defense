extends Area2D

@export var level: Node2D
@export var HUD : Control

func _on_body_entered(body: Node2D) -> void:
	assert(level, "no level Object assigned!")
	assert(HUD, "no HUD Object assigned!")
	level.update_enemies_passed_count(-1)
	HUD.update_label(GlobalScript.HUD_LABELS.enemies_passed_count, -1)
	body.queue_free()
