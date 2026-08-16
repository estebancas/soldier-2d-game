extends Area2D

# Signals allowsto trigger code based 
# on events that happend on game

# Hint: the "%" sign before the import 
# is used to avoid literal path imports 
# with "../../" wich is considered a bad practice
@onready var game_manager: Node = %GameManager
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _on_body_entered(body: Node2D) -> void:
	# inpector -> collision -> Mask (n): to decide on which elements collide
	game_manager.add_point();
	# This animation hides the coin from UI and play the sound
	# then call the queue_free() method
	# read about AnimationPlayer for this
	animation_player.play("pickup");
