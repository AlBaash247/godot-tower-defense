extends Marker2D

@export var spawn_intercal_min:float = 1
@export var spawn_intercal_max:float = 2.5

@export var ENEMY_LIST : Array[PackedScene] = []

func _ready() -> void:
	spawn_enemy()


func spawn_enemy() -> void:
	
	var ememy_scene : PackedScene = ENEMY_LIST.pick_random()
	var enemy_obj : CharacterBody2D = ememy_scene.instantiate()
	enemy_obj.scale = Vector2(0.1, 0.1)
	add_child(enemy_obj)
	get_tree().create_timer(randf_range(spawn_intercal_min,spawn_intercal_max)).timeout.connect(spawn_enemy)
