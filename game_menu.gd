extends CanvasLayer



func _on_pause_pressed() -> void:
	get_tree().paused = !get_tree().paused
	$Pause.text = "Resume" if get_tree().paused else "Pause"


func _on_quit_to_main_pressed() -> void:
	get_tree().change_scene_to_file("res://menu.tscn")
