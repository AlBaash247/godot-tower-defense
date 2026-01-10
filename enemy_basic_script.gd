extends CharacterBody2D

signal SIGNAL_ENEMY_KILLED

@export var speed:float = 200
@export var health:float = 100

@onready var health_bar: ProgressBar = %HealthBar


func _ready() -> void:
	health_bar.max_value = health
	health_bar.value = health


func _physics_process(delta: float) -> void:
	velocity = Vector2(-speed, 0)
	move_and_slide()


func take_damage(damage : int):
	health -= damage
	health_bar.value = health
	
	if health <= 0:
		print("SIGNAL_ENEMY_KILLED emit")
		SIGNAL_ENEMY_KILLED.emit()
		queue_free()


func on_game_over():
	queue_free()
