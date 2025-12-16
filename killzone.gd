extends Area2D
@onready var timer: Timer = $Timer

func _on_body_entered(body: CharacterBody2D) -> void:
	timer.start()
	if timer.timeout:
		body.position.x =113
		body.position.y=88
		
