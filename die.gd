extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(2).timeout
	$CanvasLayer/ColorRect2.visible=true
	for i in range($CanvasLayer/ColorRect2/Label.text.length()+1):
		$AudioStreamPlayer2.pitch_scale=randf_range(0.9, 1.1)
		
		$CanvasLayer/ColorRect2/Label.visible_characters += 1
		if $CanvasLayer/ColorRect2/Label.text[$CanvasLayer/ColorRect2/Label.visible_characters-1] != " ":
			$AudioStreamPlayer2.play()
		await get_tree().create_timer(0.04).timeout
	await get_tree().create_timer(3).timeout
	get_tree().change_scene_to_file("res://results.tscn")

func _process(_delta):
	if $AudioStreamPlayer2.playing:
			$CanvasLayer/ColorRect2/open.show()
	else:
		$CanvasLayer/ColorRect2/open.hide()
	await get_tree().create_timer(0.02).timeout
