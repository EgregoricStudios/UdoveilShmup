extends Node2D

@onready var base_enemy: CharacterBody2D = $".."
const RATE_OF_FIRE: float = 1.0
const ONE: float = 1.0
const KYLA_KITE_PEW = preload("uid://jqdwr774j0vj") #projectile scene
# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func Shoot():
	await get_tree().create_timer((ONE/RATE_OF_FIRE)).timeout
	var kya_kite_pew = KYLA_KITE_PEW.instantiate()
	base_enemy.add_sibling(kya_kite_pew)
	kya_kite_pew.global_transform = global_transform
	Shoot()
