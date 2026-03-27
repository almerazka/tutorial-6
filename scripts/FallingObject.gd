extends Area2D

@export var sceneName: String

func _on_FallArea_body_entered(body):
	if body.get_name() == "Player":
		Global.lives -=1
		
		if Global.lives <= 0:
			get_tree().change_scene_to_file.call_deferred(str("res://scenes/GameOver.tscn"))
		else:
			body.respawn()
