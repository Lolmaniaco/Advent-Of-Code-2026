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
	var current_node = aux_corner
	var already_visited: Array = [aux_corner]
	var steps: int = 0
	var middle_point: int = (position_counters[2] + position_counters[1]) / 8

	while steps < middle_point:
		for i in connections[current_node]:
			if i not in already_visited and connections[i].size() == 3:
				already_visited.append(i)
				current_node = i
				steps += 1
				break

	connections.sort()
	var right_node: String
	for i in connections[current_node]:
		if i not in already_visited and connections[i].size() == 3:
			right_node = i

	var left_node: String = already_visited[-2]
	steps = 1
	for i in connections[current_node]:
		if i != left_node and i != right_node and i not in already_visited:
			already_visited.append(i)
			current_node = i
			break

	while steps != middle_point:
		for i in connections[current_node]:
			if i in already_visited:
				continue

			if left_node in connections[i]:
				left_node = i
			elif right_node in connections[i]:
				right_node = i
			else:
				current_node = i

		already_visited.append(current_node)
		steps += 1
	print("")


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
