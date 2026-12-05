extends Control

const BARCODES = "res://Retos/7 y 8/barcodes.txt"

var possible_barcode = ["r", "o", "y", "g", "b", "v"]
var barcodes: Array[String] = []


func _ready() -> void:
	var file = FileAccess.open(BARCODES, FileAccess.READ)
	get_barcodes_as_long_string(file)
	file.close()
	calculate_barcodes(barcodes)


func get_barcodes_as_array(file: FileAccess) -> void:
	while not file.eof_reached():
		var line = file.get_line()
		if line == "":
			break
		barcodes.append(line)


func get_barcodes_as_long_string(file: FileAccess) -> void:
	var a: String = file.get_line()
	while not file.eof_reached():
		a += file.get_line()

	barcodes.append(a)


func calculate_barcodes(code_array: Array[String]) -> void:
	var minimum_cost: int = 0
	for code in code_array:
		minimum_cost += calculate_minimum_mod(code)
	print("Costo final: ", minimum_cost)


func calculate_minimum_mod(code: String) -> int:
	var mod: int = 1
	print("Code length: ", code.length())
	print("Code: ", code)
	while true:
		var error_found: bool = false

		for j in range(mod):
			var aux: String = ""
			for i in range(j, code.length(), mod):
				var aux_code = code[i]
				if aux_code == "?":
					continue
				if aux == "":
					aux = aux_code
					continue
				if aux == aux_code:
					continue

				error_found = true
				break

			if error_found:
				break

		if not error_found:
			return mod

		mod += 1

	return - 1
