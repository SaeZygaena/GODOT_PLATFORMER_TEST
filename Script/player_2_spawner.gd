extends Node2D

var is_player_two = false;
var is_player_one = false;
@export var pos_one : Marker2D;
@export var pos_two : Marker2D;
var player_two_preload = preload("res://Node/Player/player.tscn")
var player_instance = PlayerMovement.new()
var player_instance_one = PlayerMovement.new()

func _ready():
	player_instance = player_two_preload.instantiate()
	player_instance_one = player_two_preload.instantiate()


func _process(_delta):
	
	if (!is_player_two && Input.is_action_pressed("spawn_player2")):
		player_instance.id = 1;
		player_instance.position = pos_one.position;
		add_child(player_instance);
		is_player_two = true;

	if (!is_player_one && Input.is_action_pressed("spawn_player1")):
		player_instance_one.id = 0;
		player_instance_one.position = pos_two.position;
		add_child(player_instance_one);
		is_player_one = true;
