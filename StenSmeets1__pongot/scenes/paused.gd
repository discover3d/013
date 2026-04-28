extends Label


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	_pause_game()
	
func _pause_game():
	if Input.is_action_just_pressed("ui_cancel"):
		if (get_tree().paused == false):
			get_tree().paused = true
			set_visible(true)
		elif (get_tree().paused == true):
			get_tree().paused = false	
			set_visible(false)


func _on_main_menu_button_pressed():
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
	get_tree().paused = false


func _on_quit_game_button_pressed():
	get_tree().quit()
