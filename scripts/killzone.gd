extends Area2D

@onready var timer: Timer = $Timer

func _on_body_entered(body: Node2D) -> void:
	print("You died!")
	# Slow game down "animation"
	Engine.time_scale = 0.5
	# Remove collision shape
	body.get_node("CollisionShape2D").queue_free() 
	timer.start();


func _on_timer_timeout() -> void:
	# reset to normal speed
	Engine.time_scale = 1.0
	# restart game
	get_tree().reload_current_scene();
