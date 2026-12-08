extends Control

const CONNECTIONS_MANUAL = "res://Retos/11 y 12/connections_manual.txt"

var connections_manual: Array = []
var connections: Dictionary = {}
var aux_corner: String = ""
var position_counters: Array = [0, 0, 0, 0]


func _ready() -> void:
	_load_connections(CONNECTIONS_MANUAL)
	_read_connections()
	_extract_information()
	_find_center_node()


func _extract_information() -> void:
	for i in connections:
		position_counters[connections[i].size() - 1] += 1
		if aux_corner == "" and connections[i].size() == 2:
			aux_corner = i


func _find_center_node() -> void:
	var lateral_center_found: bool = false
	var current_node = aux_corner
	var already_visited: Array = [aux_corner]
	var steps: int = 0

	while not lateral_center_found:
		for i in connections[current_node]:
			if i not in already_visited and connections[i].size() == 3:
				already_visited.append(i)
				current_node = i
				steps += 1

			var x = position_counters[2] / 8
			if steps == x:
				lateral_center_found = true

	steps = 0
	already_visited.clear()


func _read_connections() -> void:
	for line: String in connections_manual:
		var data: PackedStringArray = line.split("-")
		var x = data[0]
		var y = data[1].split(",")

		if x not in connections:
			connections[x] = y
		else:
			connections[x].append_array(y)

		for i in y:
			if i not in connections:
				connections[i] = PackedStringArray([x])
			else:
				connections[i].append(x)


func _load_connections(path: String) -> void:
	var file = FileAccess.open(path, FileAccess.READ)
	var line = file.get_line()
	while not file.eof_reached():
		connections_manual.append(line)
		line = file.get_line()
