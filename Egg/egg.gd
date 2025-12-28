extends Area2D

# Added random egg creation every _ seconds via signal //Levels/level1.tscn::GDScript_1jijn
# smoothed out animation for the tweens

func _on_body_entered(body):
	if body.name == "Player":
		var tween = get_tree().create_tween()
		var tweenFade = get_tree().create_tween()
		tween.tween_property(self, "position", position - Vector2(0, 150), 0.5)
		tween.tween_property(self, "modulate:a", 0, 0.3)
		tween.tween_callback(queue_free)
		body.eggs += 1
		
