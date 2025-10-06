extends AnimatedSprite2D

var player;
@export var player_one_frames = SpriteFrames
@export var player_two_frames = SpriteFrames

func _ready():
	play("Idle")
	player = get_parent();
	player.connect("change_animation", change_animation)
	player.connect("change_frames", change_spriteframe)

func change_spriteframe(id):
	if id == 0:
		sprite_frames = player_one_frames;
	elif id == 1:
		sprite_frames = player_two_frames;

func change_animation():
	if player.player_attacking:
		play("Attack")
	elif player.player_jumping:
		play("Walk")
	elif player.player_running:
		play("Walk")
	else:
		play("Idle");
	pass
