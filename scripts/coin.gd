extends Area2D

# Signals allowsto trigger code based 
# on events that happend on game

func _on_body_entered(body: Node2D) -> void:
	# inpector -> collision -> Mask (n): to decide on which elements collide
	print("+1 coin")
	queue_free()
