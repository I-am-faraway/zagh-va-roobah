extends Node

signal health_changed(current_health, max_health)
var camera_animation: AnimationPlayer

var targt_scene_path
var current_level: int = 1
var unlocked_level: Array = [1]
var max_health: int = 100
var current_health: int = max_health

const SAVE_PATH = "user://SavedGame.json"

func _ready():
	if current_health <= 0:
		var player = get_tree().root.find_child("Player", true, false)
		player.emit_signal("death")

func complete_level():
	var next_level = current_level + 1
	if not next_level in unlocked_level:
		unlocked_level.append(next_level)
	save_game()
	targt_scene_path = "res://scenes/tests/game_manager.tscn"
	get_tree().change_scene_to_file("res://scenes/tests/loading_screen.tscn")

func go_to_level(level):
	if level in unlocked_level:
		targt_scene_path = "res://scenes/levels/level_%d.tscn" % level
		get_tree().change_scene_to_file("res://scenes/tests/loading_screen.tscn")

func save_game():
	var data = {
		"unlocked_level": unlocked_level,
		"current_level": current_level,
	}
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(data))
		file.close()

func load_game():
	if !FileAccess.file_exists(SAVE_PATH):
		return
	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file:
		var parsed = JSON.parse_string(file.get_as_text())
		file.close()
		if parsed:
			unlocked_level = parsed["unlocked_level"]
			current_level = parsed["current_level"]

func take_damage(amount: int = 1):
	if current_health <= 0:
		return
	current_health = max(0, current_health - amount)
	emit_signal("health_changed", current_health, max_health)

func reset_health():
	current_health = max_health
	emit_signal("health_changed", current_health, max_health)

func camera_shake():
	camera_animation = get_tree().root.find_child("camera animation", true, false)
	camera_animation.play("camera_shake")
