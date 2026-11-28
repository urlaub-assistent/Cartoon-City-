extends Node
## Central state for the player's profile and global progress.

signal player_name_changed(new_name: String)

var player_display_name: String = "Spieler"
var first_launch: bool = true


func set_player_display_name(value: String) -> void:
	var cleaned := value.strip_edges()
	if cleaned.is_empty():
		return
	player_display_name = cleaned
	player_name_changed.emit(player_display_name)


func get_save_data() -> Dictionary:
	return {
		"player_display_name": player_display_name,
		"first_launch": first_launch
	}


func load_save_data(data: Dictionary) -> void:
	player_display_name = str(data.get("player_display_name", "Spieler"))
	first_launch = bool(data.get("first_launch", true))
