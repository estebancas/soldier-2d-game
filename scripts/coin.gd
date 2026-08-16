extends Area2D

# Signals allowsto trigger code based 
# on events that happend on game

# Hint: the "%" sign before the import 
# is used to avoid literal path imports 
# with "../../" wich is considered a bad practice
@onready var game_manager: Node = %GameManager

func _on_body_entered(body: Node2D) -> void:
	# inpector -> collision -> Mask (n): to decide on which elements collide
	game_manager.add_point();
	queue_free()
