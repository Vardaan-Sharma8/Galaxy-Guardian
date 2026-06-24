extends CharacterBody2D

signal shoot_lazer
@onready var muzzel: Marker2D = $Muzzel
@onready var main_ap: AnimationPlayer = $MainAP
@export var speed : float = 150

func shoot() :
	shoot_lazer.emit()
	$FlashAP.play("default")

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("shoot") :
		shoot()

func _physics_process(_delta: float) -> void:
	#Checking input and determing the direction of player movement
	var x_dir := Input.get_axis("move_left", "move_right")
	var y_dir := Input.get_axis("move_up", "move_down")
	
	#Playing appropriate animation
	if y_dir < 0 :
		main_ap.play("up")
	elif y_dir > 0 :
		main_ap.play("down")
	else :
		main_ap.play("default")
	
	#calculating speed and moving the player
	var direction = Vector2(x_dir, y_dir).normalized()
	velocity = speed * direction
	move_and_slide()
	
	#Clamping the player
	var viewp_size = get_viewport_rect().size
	global_position = global_position.clamp(Vector2.ZERO, viewp_size)
