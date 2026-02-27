extends CharacterBody2D

#region constants
const SPEED = 50 #change var speed_multiplier to alter player movement by ship selection
#endregion

#region onready vars
@onready var sta_r_vbeam_0: AnimatedSprite2D = $StaRV/StaRVbeam0
@onready var sta_r_vbeam_1: AnimatedSprite2D = $StaRV/StaRVbeam1
@onready var sta_rv: AnimatedSprite2D = $StaRV/StaRV
@onready var sta_rv_direct: RayCast2D = $StaRV/StaRVDirect
@onready var sta_rv_marginal: RayCast2D = $StaRV/StaRVMarginal
@onready var sta_rv_marginal_2: RayCast2D = $StaRV/StaRVMarginal2
@onready var health_bar_label: Label = $healthbarcontainer/Node2D/Healthbar
@onready var overshield_bar_label: Label = $healthbarcontainer/Node2D2/Overshieldbar
#endregion

#region regular vars
var screen_size
var dead = false
var health: float = 20
var max_health: float = 20
var speed_multiplier: float = 5.0
var shooting = false
var damage_direct: int = 20
var damage_marginal: int = 10
#endregion

#region ready
func _ready() -> void:
	screen_size = get_viewport_rect().size
#endregion

#region phys process and all pets
func _physics_process(delta): # Called every frame. 'delta' is the elapsed time since the previous frame.
	if dead:
		return
	Move(delta)
	if shooting:
		return
	if Input.is_action_pressed("shoot"):
		Fire()
		shooting = true

func Fire(): 
	sta_r_vbeam_0.play("default")
	sta_r_vbeam_1.play("default")
	if sta_rv_direct.is_colliding():
		sta_rv_direct.get_collider().Hurt(damage_direct)
	await sta_r_vbeam_0.frame_changed
	if sta_rv_marginal.is_colliding():
		sta_rv_marginal.get_collider().Hurt(damage_marginal)
	if sta_rv_marginal_2.is_colliding():
		sta_rv_marginal_2.get_collider().Hurt(damage_marginal)
	await sta_r_vbeam_0.animation_finished
	shooting = false

func Move(delta):
	var move_speed = Vector2.ZERO
	var action_move = Vector2.ZERO
	if Input.is_action_pressed("d"):
		move_speed.x += speed_multiplier
	if Input.is_action_pressed("a"):
		move_speed.x -= speed_multiplier
	if Input.is_action_pressed("w"):
		move_speed.y -= speed_multiplier
	if Input.is_action_pressed("s"):
		move_speed.y += speed_multiplier
	if move_speed.length() > 0:
		action_move = move_speed * SPEED
	position += action_move * delta
	position.x = clamp(position.x, 0, screen_size.x)
	position.y = clamp(position.y, 0, screen_size.y)
	move_and_slide()
#endregion

#region take damage and die
func Hurt(damage:int):
	health -= damage
	if health <= 0:
		Kill()
	else:
		var health_bar: float = (health/max_health)
		health_bar_label.visible_ratio = health_bar

func Kill():
	dead = true
	if health_bar_label:
		health_bar_label.queue_free()
	set_physics_process(false)
	set_process(false)
	sta_rv.play("kill")
	await sta_rv.animation_finished
	queue_free()
#endregion
