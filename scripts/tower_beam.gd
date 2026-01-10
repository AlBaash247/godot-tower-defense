extends Sprite2D

@export var speed:float = 1000
@export var damage:int = 25

func _physics_process(delta: float) -> void:
	global_position += Vector2(speed * delta, 0)


func _on_area_2d_body_entered(body: Node2D) -> void:
	assert(body.has_method("take_damage"), body.name+" Object doesn't have take_damage(d) function")
	body.take_damage(damage)
	queue_free()
