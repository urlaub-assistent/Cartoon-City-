extends Node
## Saves the player's progress locally on the device.

signal save_completed(success: bool)
signal load_completed(success: bool)

const SAVE_PATH: String = "user://project_cartoon_city_save.json"


func save_game() -> bool:
	var payload := {
		"save_version": 1,
		"game_state": GameState.get_save_data(),
		"economy": EconomyManager.get_save_data(),
		"missions": MissionManager.get_save_data()
	}

	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file == null:
		save_completed.emit(false)
		return false

	file.store_string(JSON.stringify(payload, "\t"))
	file.close()
	save_completed.emit(true)
	return true


func load_game() -> bool:
	if not FileAccess.file_exists(SAVE_PATH):
		load_completed.emit(false)
		return false

	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file == null:
		load_completed.emit(false)
		return false

	var parsed: Variant = JSON.parse_string(file.get_as_text())
	file.close()

	if not parsed is Dictionary:
		load_completed.emit(false)
		return false

	GameState.load_save_data(parsed.get("game_state", {}))
	EconomyManager.load_save_data(parsed.get("economy", {}))
	MissionManager.load_save_data(parsed.get("missions", {}))
	load_completed.emit(true)
	return true
