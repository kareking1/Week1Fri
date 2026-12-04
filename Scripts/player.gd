extends CharacterBody2D

var dead = false
@export var hp = 4
@export var SPEED = 10.0
@export var JUMP_VELOCITY = -50.0
var cameraCenterY = position
var acceleration = 20
var jump_time = 0
var jump_max_time = 10
var jump_additional_speed = -10
var gravity_acceleration = 8
var terminal_fall_speed = 160

func _ready():
	velocity.x = SPEED

func _physics_process(delta: float):
	if is_on_floor() and Input.is_action_pressed("face_button_down") and jump_time == 0:
		jump_time = 1
		velocity.y += JUMP_VELOCITY
	if jump_time != 0 and Input.is_action_pressed("face_button_down"):
		velocity.y += jump_additional_speed
		jump_time = jump_time + 1 if jump_time + 1 <= jump_max_time else jump_max_time
		if jump_time == jump_max_time: jump_time = 0
	if jump_time != 0 and not Input.is_action_pressed("face_button_down"):
		jump_time = 0
	if not is_on_floor():
		velocity.y = velocity.y + gravity_acceleration if gravity_acceleration + velocity.y <= terminal_fall_speed else terminal_fall_speed
	
	move_and_slide()
	$Animation.play("run")
