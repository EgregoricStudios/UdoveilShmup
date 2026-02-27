extends Node2D

var dropspeed: Vector2 = Vector2(0, 60)

func _ready() -> void:
	expire()

func _physics_process(delta: float) -> void:
	position += dropspeed * delta

func expire():
	await get_tree().create_timer(10).timeout
	queue_free()
