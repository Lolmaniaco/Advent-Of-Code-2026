extends Control

const ITEMS_ID = "res://Retos/1/ItemsID.txt"


func _ready() -> void:
	open_items_data(ITEMS_ID, true)
	open_items_data(ITEMS_ID, false)


func open_items_data(path: String, calculate_max: bool) -> void:
	var start_time = Time.get_ticks_usec()

	var file = FileAccess.open(path, FileAccess.READ)
	var lines = file.get_as_text().split("\n", false)

	var item_list = {}
	for number in lines:
		if number in item_list:
			item_list[str(number)] += 1
		else:
			item_list[str(number)] = 1

	file.close()

	var multiply_values = []
	for i in range(3):
		var target_value = item_list.values().max() if calculate_max else item_list.values().min()
		var key = item_list.find_key(target_value)
		item_list.erase(key)
		multiply_values.append(int(key))

	var result = 1
	for i in multiply_values:
		result *= i

	print("Execution time: ", Time.get_ticks_usec() - start_time)
	print("Result: ", result)
	print("")
