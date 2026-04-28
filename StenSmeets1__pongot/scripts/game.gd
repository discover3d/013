extends Node2D

var p1_score = main.p1_score
var p2_score = main.p2_score

func _on_top_body_entered(body):
	body.direction.y *= -1
	$AudioStreamPlayer2D.play()

func _on_bottom_body_entered(body):
	body.direction.y *= -1
	$AudioStreamPlayer2D.play()

func _on_left_body_entered(body):
	p2_score += 1
	$score_point.play()
	body.queue_free()
	var i = preload("res://scenes/ball.tscn").instantiate()
	i.global_position = Vector2(640, 320)
	add_child(i)
	
func _on_right_body_entered(body):
	p1_score += 1
	$score_point.play()
	body.queue_free()
	var i = preload("res://scenes/ball.tscn").instantiate()
	i.global_position = Vector2(640, 320)
	add_child(i)

func _process(delta):
	var score = str(p1_score) + '-' + str(p2_score)
	$score.text = score
	if (p1_score == 5):
		print("p1 win")
	elif (p2_score == 5):
		print("p2 win")

