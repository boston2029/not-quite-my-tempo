extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var sum = 0.0
	for t in Global.closest_times:
		sum += t
	var avg = sum / Global.closest_times.size()
	
	if avg > 0:
		$Label2.text = "dragging (by %.3f seconds on average)" % abs(avg)
	elif avg < 0:
		$Label2.text = "rushing (by %.3f seconds on average)" % abs(avg)
	else:
		$Label2.text = "PERFECTLY ON TIME??"


func _on_button_pressed() -> void:
	Global.closest_times=[]
	get_tree().change_scene_to_file("res://level1.tscn")


func _on_button_2_pressed() -> void:
	get_tree().quit()
