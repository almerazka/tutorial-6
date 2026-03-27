extends Area2D
 
@export var sceneName: String
@export var is_win_area: bool = false
 
func _on_body_entered(body: Node2D) -> void:
	if body.get_name() == "Player":
 
		if is_win_area:
			get_tree().change_scene_to_file.call_deferred(str("res://scenes/" + sceneName + ".tscn"))
			return
 
		var current_scene = get_tree().get_current_scene().get_name()
		if current_scene == sceneName:
			Global.lives -= 1
 
		if Global.lives <= 0:
			get_tree().change_scene_to_file.call_deferred(str("res://scenes/GameOver.tscn"))
		else:
			body.respawn()
