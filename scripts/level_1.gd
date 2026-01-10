extends Node2D

@export var HUD : Control
@export var enemies_passed_limit = 10

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	assert(HUD, "no HUD Object assigned!")
	HUD.update_label(GlobalScript.HUD_LABELS.enemies_passed_count, 10)
	HUD.update_label(GlobalScript.HUD_LABELS.tower_level_count, 1)


func update_enemies_passed_count(count:int) -> void:
	enemies_passed_limit += count
	if enemies_passed_limit <=0:
		# end game
		HUD.toggle_game_over_label_visibility(true)
		
		# brodcast call to all child nodes calling a function "on_game_over"
		# so once this propagate_call("on_game_over") is called, 
		# each child node with this function will call its own "on_game_over" function
		propagate_call("on_game_over")
	
