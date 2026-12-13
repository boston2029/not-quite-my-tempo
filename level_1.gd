extends Node2D

var skip_dialogue = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range($CanvasLayer/ColorRect/Label.text.length()+1):
		$AudioStreamPlayer.pitch_scale=randf_range(0.9, 1.1)
		
		$CanvasLayer/ColorRect/Label.visible_characters += 1
		if $CanvasLayer/ColorRect/Label.text[$CanvasLayer/ColorRect/Label.visible_characters-1] != " ":
			$AudioStreamPlayer.play()
		if $CanvasLayer/ColorRect/Label.text[$CanvasLayer/ColorRect/Label.visible_characters-1] == ",":
			await get_tree().create_timer(0.2).timeout
		elif $CanvasLayer/ColorRect/Label.text[$CanvasLayer/ColorRect/Label.visible_characters-1] == ",":
			await get_tree().create_timer(0.5).timeout
		elif $CanvasLayer/ColorRect/Label.text[$CanvasLayer/ColorRect/Label.visible_characters-1] == "\n":
			await get_tree().create_timer(0.75).timeout
		else:
			await get_tree().create_timer(0.04).timeout
		if skip_dialogue:
			$CanvasLayer/ColorRect/Label.visible_characters = -1
			skip_dialogue=false
			break
	$CanvasLayer/ColorRect/Button.hide()
	$CanvasLayer/ColorRect/Button2.show()
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if gameevenstarted:
		var curtime = $AnimationPlayer.current_animation_position
		if a_notes.size() > 0 and curtime > a_notes[0] + 0.3:
			get_tree().change_scene_to_file("res://die.tscn")
		if s_notes.size() > 0 and curtime > s_notes[0] + 0.3:
			get_tree().change_scene_to_file("res://die.tscn")
		if d_notes.size() > 0 and curtime > d_notes[0] + 0.3:
			get_tree().change_scene_to_file("res://die.tscn")
	else:
		if $AudioStreamPlayer.playing:
			$CanvasLayer/ColorRect/open.show()
		else:
			$CanvasLayer/ColorRect/open.hide()
		await get_tree().create_timer(0.02).timeout


func _on_button_pressed() -> void:
	skip_dialogue = true
	$CanvasLayer/ColorRect/Button.hide()
	$CanvasLayer/ColorRect/Button2.show()


func _on_button_2_pressed() -> void:
	$CanvasLayer.hide()
	start_game()
var gameevenstarted = false
func start_game() -> void:
	$AnimationPlayer.play("level1")
	$Label.show()
	gameevenstarted=true
	for i in range(7):
		$Label.text=str(i+1)
		await get_tree().create_timer(0.3).timeout
	$Label.hide()

var a_notes = [2.1, 3.25, 4.2, 5.35, 6.9, 8.4, 8.7, 9.6, 10.4, 11.667, 12.817, 13.767, 14.917, 16.467, 17.967, 18.267, 19.167]
var s_notes = [2.4, 3.0, 3.55, 4.5, 5.1, 5.65, 6.6, 7.2, 9.0, 10.1, 10.7, 10.85, 11.333, 11.483, 11.967, 12.567, 13.117, 14.067, 14.667, 15.217, 16.167, 16.767, 18.567, 19.667]
var d_notes = [2.7, 3.85, 4.8, 5.95, 6.3, 7.5, 7.8, 8.1, 9.3, 9.9, 11.0, 11.15, 12.267, 13.417, 14.367, 15.517, 15.867, 17.067, 17.367, 17.667, 18.867, 19.467]

func _input(event):
	if !gameevenstarted: return
	if event.is_action_pressed("a"):
		$C.play()
		var currentTime = $AnimationPlayer.current_animation_position
		var smallest_abs = 999.0
		var signed_diff = 0.0
		var closestTime = 0.0
		for t in a_notes:
			var diff = currentTime - t
			if abs(diff) < smallest_abs:
				smallest_abs=abs(diff)
				signed_diff=diff
				closestTime=t
		
		a_notes.erase(closestTime)
		if abs(signed_diff) > 0.3:
			get_tree().change_scene_to_file("res://die.tscn")
		else:
			Global.closest_times.append(signed_diff)
	if event.is_action_pressed("s"):
		$Dnote.play()
		var currentTime = $AnimationPlayer.current_animation_position
		var smallest_abs = 999.0
		var signed_diff = 0.0
		var closestTime = 0.0
		for t in s_notes:
			var diff = currentTime - t
			if abs(diff) < smallest_abs:
				smallest_abs=abs(diff)
				signed_diff=diff
				closestTime=t
		Global.closest_times.append(signed_diff)
		s_notes.erase(closestTime)
		if abs(signed_diff) > 0.3:
			get_tree().change_scene_to_file("res://die.tscn")
	if event.is_action_pressed("d"):
		$E.play()
		var currentTime = $AnimationPlayer.current_animation_position
		var smallest_abs = 999.0
		var signed_diff = 0.0
		var closestTime = 0.0
		for t in d_notes:
			var diff = currentTime - t
			if abs(diff) < smallest_abs:
				smallest_abs=abs(diff)
				signed_diff=diff
				closestTime=t
		Global.closest_times.append(signed_diff)
		d_notes.erase(closestTime)
		if abs(signed_diff) > 0.1:
			get_tree().change_scene_to_file("res://die.tscn")

func _on_audio_stream_player_2_finished() -> void:
	# dump results
	get_tree().change_scene_to_file("res://results.tscn")

const noteScene = preload("res://Note.tscn")
func spawn_note(lane: String):
	var newnote = noteScene.instantiate()
	get_node(lane).add_child(newnote)


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	# dump results
	get_tree().change_scene_to_file("res://results.tscn")
