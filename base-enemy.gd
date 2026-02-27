extends CharacterBody2D

var health: float = 100
var max_health: float = 100

const KYLA_KITE_PEW = preload("uid://jqdwr774j0vj")
const MOB_SPEED = 240 #pixels per second

@onready var shooter_2: Node2D = $shooter2
@onready var shooter_1: Node2D = $shooter1

const SHOOTER_1 = preload("uid://4pjwvxnlgt37")

@onready var delay = (SHOOTER_1.rate_of_fire/2)

func _ready():
	shooter_1.Shoot()
	await get_tree().create_timer(.5).timeout
	shooter_2.Shoot()


func _process(_delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	var move_speed: Vector2 
	pass
	move_speed.y += MOB_SPEED
	position += move_speed * delta

func Hurt(damage:float):
	health -= damage
	if health <= 0:
		Kill()
	else:
		var health_bar: float = (health/max_health)
		$healthlabel.visible_ratio = health_bar

func Kill():
	$healthlabel.hide()
	$AnimatedSprite2D.play("kill")
	await $AnimatedSprite2D.animation_finished
	queue_free()
