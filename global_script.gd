extends Node

#enum is a data type that defines a set of named integer constants
# so enemies_passed_count = 0, enemies_killed_count = 1, tower_level_count = 2, tower_exp_count = 3
enum HUD_LABELS {enemies_passed_count, enemies_killed_count, tower_level_count, tower_exp_count}

signal SIGNAL_KILL_COUNT
enum MY_SIGNALS_KEYS {SIGNAL_KILL_COUNT}


func emit(signal_index : int) -> void:
	var selected_signal_string : String
	selected_signal_string = MY_SIGNALS_KEYS.keys()[signal_index]
	
	assert(selected_signal_string, "selected signal isn't implemented !!!!!")
	emit_signal(selected_signal_string, HUD_LABELS.enemies_killed_count, 1)
