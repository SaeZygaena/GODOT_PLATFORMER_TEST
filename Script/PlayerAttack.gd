extends Node
class_name  PlayerAttack

var is_attacking = false
var player

func init(main):
	player = main;
	pass

func test():
	if (!is_attacking):
		is_attacking = true
		pass
		
func AttackFinished():
	is_attacking = false
