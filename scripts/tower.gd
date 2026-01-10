extends Sprite2D

@export var health := 1000
@export var fire_rate_per_second := 1.0

# select level root node
@export var tower_beams_container_path : NodePath

const TOWER_BEAM_SCENE = preload("uid://chj3h3denjfjy")
@onready var fire_rate_timer: Timer = %FireRateTimer
@onready var health_bar: ProgressBar = %HealthBar

func _ready() -> void:
	fire_rate_timer.wait_time = fire_rate_per_second
	fire_rate_timer.timeout.connect(_on_timer_timeout)
	fire_rate_timer.start()
	health_bar.max_value = health
	health_bar.value = health
	

	
func _on_timer_timeout() -> void:

	var tower_beam_obj := TOWER_BEAM_SCENE.instantiate()
	const offset_postion := Vector2(200.0, -90)
	const offset_scale := Vector2(0.35, 0.35)
	
	var tower_beams_container := get_node(tower_beams_container_path)
	tower_beams_container.add_child(tower_beam_obj)
	
	if tower_beam_obj:
		tower_beam_obj.global_position =  global_position + offset_postion
		tower_beam_obj.scale = offset_scale
	


func _on_area_2d_body_entered(body: Node2D) -> void:
	health -= body.health
	health_bar.value = health
	
	if health <= 0:
		get_tree().quit()


func on_game_over():
	queue_free()
