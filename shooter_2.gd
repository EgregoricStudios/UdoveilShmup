extends Node2D

@onready var baseenemy: CharacterBody2D = $".."
const rate_of_fire: float = 1.0
const one: float = 1.0
const KYLA_KITE_PEW = preload("uid://jqdwr774j0vj")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	
func Shoot():
	await get_tree().create_timer((one/rate_of_fire)).timeout
	var kylakitepew = KYLA_KITE_PEW.instantiate()
	baseenemy.add_sibling(kylakitepew)
	kylakitepew.global_transform = global_transform
	Shoot()
