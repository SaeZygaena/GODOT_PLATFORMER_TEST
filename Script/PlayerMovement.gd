extends CharacterBody2D
class_name PlayerMovement
@export var speed = 400
@export var jump_velocity = -400.0
@export var dash_velocity = 2000
var direction = 1
var can_dash = true
var is_dashing = false

var player_jumping = false;
var player_running = false;
var player_attacking = false;

@export var id = 0;

signal change_animation();
signal change_frames();

var attack := PlayerAttack.new()

func _ready():
	#change_animation.connect($AnimatedSprite2D.change_animation)
	#change_frames.connect($AnimatedSprite2D.change_spriteframe)
	$AnimatedSprite2D.play()
	$AnimatedSprite2D.animation = "Idle"
	$TimerCooldown.timeout.connect(_on_timer_timeout)
	$DashDuration.timeout.connect(_on_dash_timeout)
	if (id == 1):
		self.modulate = Color("e9d900");
		change_frames.emit(id);
	
func _physics_process(delta):
	var input_dir = 0;
	
	if id == 0:
		if not is_on_floor():
			velocity.y += get_gravity().y * delta;
	
		if Input.is_action_pressed("move_right"):
			input_dir = 1
		if Input.is_action_pressed("move_left"):
			input_dir = -1;

		if Input.is_action_pressed("jump") && is_on_floor():
			velocity.y = jump_velocity
	
		if Input.is_action_pressed("dash") && can_dash:
			can_dash = false
			$TimerCooldown.start()
			$DashDuration.start()
			is_dashing = true
		
		if Input.is_action_just_pressed("attack_player1"):
			attack.test();
	
	if id == 1:
		if not is_on_floor():
			velocity.y += get_gravity().y * delta;
	
		if Input.is_action_pressed("move_right_player2"):
			input_dir = 1
		if Input.is_action_pressed("move_left_player2"):
			input_dir = -1;

		if Input.is_action_pressed("jump_player_2") && is_on_floor():
			velocity.y = jump_velocity
	
		if Input.is_action_pressed("dash_player2") && can_dash:
			can_dash = false
			$TimerCooldown.start()
			$DashDuration.start()
			is_dashing = true
		
		if Input.is_action_just_pressed("attack_player2"):
			attack.test();
		
	velocity.x = input_dir * speed
	
	if is_dashing:
		velocity.x += dash_velocity * direction
	
	if velocity.x != 0:
		if (!player_running):
			player_running = true;
			change_animation.emit();
		$AnimatedSprite2D.flip_h = velocity.x < 0
	else:
		if(player_running):
			player_running = false
			change_animation.emit();
		
	if $AnimatedSprite2D.flip_h:
		direction = -1
	else:
		direction = 1
	
	move_and_slide()
	
func _on_timer_timeout():
	can_dash = true

func _on_dash_timeout():
	is_dashing = false
