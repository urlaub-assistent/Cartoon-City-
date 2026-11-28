extends Node
## Mission framework for future story and side missions.
## The story itself is deliberately not started in the current environment test.

signal mission_started(mission_id: String)
signal mission_progress_changed(mission_id: String, completed_count: int, total_count: int)
signal mission_finished(mission_id: String, success: bool)

var active_mission_id: String = ""
var active_mission_title: String = ""
var objectives: Array[Dictionary] = []


func start_mission(mission_id: String, title: String, objective_titles: Array[String]) -> bool:
	if mission_id.strip_edges().is_empty() or objective_titles.is_empty():
		return false

	active_mission_id = mission_id
	active_mission_title = title
	objectives.clear()

	for objective_title in objective_titles:
		objectives.append({
			"title": objective_title,
			"completed": false
		})

	mission_started.emit(active_mission_id)
	mission_progress_changed.emit(active_mission_id, 0, objectives.size())
	return true


func complete_objective(index: int) -> bool:
	if index < 0 or index >= objectives.size():
		return false
	if bool(objectives[index]["completed"]):
		return false

	objectives[index]["completed"] = true
	var completed_count := 0
	for objective in objectives:
		if bool(objective["completed"]):
			completed_count += 1

	mission_progress_changed.emit(active_mission_id, completed_count, objectives.size())

	if completed_count == objectives.size():
		finish_mission(true)

	return true


func finish_mission(success: bool) -> void:
	if active_mission_id.is_empty():
		return
	var finished_id := active_mission_id
	active_mission_id = ""
	active_mission_title = ""
	objectives.clear()
	mission_finished.emit(finished_id, success)


func get_save_data() -> Dictionary:
	return {
		"active_mission_id": active_mission_id,
		"active_mission_title": active_mission_title,
		"objectives": objectives
	}


func load_save_data(data: Dictionary) -> void:
	active_mission_id = str(data.get("active_mission_id", ""))
	active_mission_title = str(data.get("active_mission_title", ""))
	objectives.clear()
	var saved_objectives: Variant = data.get("objectives", [])
	if saved_objectives is Array:
		for item in saved_objectives:
			if item is Dictionary:
				objectives.append({
					"title": str(item.get("title", "")),
					"completed": bool(item.get("completed", false))
				})
