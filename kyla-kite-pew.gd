extends Node2D

var dropspeed: Vector2 = Vector2(0, 600)
@onready var ray_cast_2d: RayCast2D = $RayCast2D
var damage = 10.0

func _ready() -> void:
	expire()

func _physics_process(delta: float) -> void:
	position += dropspeed * delta
	if ray_cast_2d.is_colliding():
		ray_cast_2d.get_collider().Hurt(damage)
		queue_free()

func expire():
	await get_tree().create_timer(10).timeout
	queue_free()
