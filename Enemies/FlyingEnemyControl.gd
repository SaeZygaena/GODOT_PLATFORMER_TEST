extends CharacterBody2D

@export var area : Area2D
@export var nav_agent : NavigationAgent2D

var target_position = Vector2.ZERO

var speed = 5000.0
var collision

func _ready():
	collision = area.get_node_or_null("CollisionShape2D")
	define_point()
	$TimerPositionChange.timeout.connect(define_point)
	pass

func define_point():
	
	var shape = collision.shape as RectangleShape2D
	print(shape);
	if shape is RectangleShape2D:
		var half = shape.size * 0.5
		target_position = Vector2(
		randf_range(-half.x, half.x),
		randf_range(-half.y, half.y)
		)
		
	target_position = collision.to_global(target_position)
	
	nav_agent.target_position = target_position;
	pass

func _physics_process(delta: float):
	var final_position = nav_agent.get_next_path_position()
	var dir = position.direction_to(final_position).normalized()
	velocity = dir * speed * delta
	move_and_slide()
	pass
