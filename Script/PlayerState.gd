extends Node

var player_jumping = false;
var player_running = false;
var player_attacking = false;

func OnChangeState(state: bool, id: int):
	if id == 1:
		player_jumping = state;
	elif id == 2:
		print("I run" , state);
		player_running = state;
	elif id == 3:
		player_attacking = state;
	
	
