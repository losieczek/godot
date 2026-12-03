
extends Node

const SAVE_PATH = "user://savegame.json"

var contents_to_save: Dictionary = {
	"progress_bar_value": 0.0,
	"player_x": 0.0,
	"player_y": 0.0
}


func _ready() -> void:
	call_deferred("_load")


func _save():
	var player = get_tree().get_first_node_in_group("player")

	if player == null:
		return

	contents_to_save["player_x"] = player.global_position.x
	contents_to_save["player_y"] = player.global_position.y

	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	file.store_string(JSON.stringify(contents_to_save))
	file.close()


func _load():
	if not FileAccess.file_exists(SAVE_PATH):
		return

	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	var save_data = JSON.parse_string(file.get_as_text())
	file.close()

	if save_data == null:
		return

	contents_to_save = save_data

	var player = get_tree().get_first_node_in_group("player")

	if player == null:
		return

	if save_data.has("player_x") and save_data.has("player_y"):
		player.global_position = Vector2(
			save_data["player_x"],
			save_data["player_y"]
		)
