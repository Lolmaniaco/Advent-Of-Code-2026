extends Control

const COMMANDS = "res://Retos/9 y 10/commands.txt"

var array_commands: Array = []
var functions: Array[Callable] = []


func _ready() -> void:
	_read_commands(COMMANDS)
	_interpret_commands()
	print("Sum of all combinations of 3 buttons: ", _calculate_combinatory_results())
	print("Sum of all combinations of buttons that are under 9999: ", _calculate_tree_of_possibilities())


func _calculate_tree_of_possibilities() -> int:
	var possibilities: Dictionary = {}
	var pending: Array = [0]
	var sum_total: int = 0
	while pending.size() > 0:
		for i in functions:
			var result = i.call(pending.front())
			if result in possibilities or result > 9999:
				continue
			possibilities[result] = true
			pending.append(result)
			sum_total += result

		pending.pop_front()

	return sum_total


func _calculate_combinatory_results() -> int:
	var array_results: Array[int] = []
	var sum_total: int = 0
	for i in functions:
		var first: int = 0
		first = i.call(first)
		if first not in array_results:
			array_results.append(first)
			sum_total += first

		for j in functions:
			var second: int = first
			second = j.call(second)
			if second not in array_results:
				array_results.append(second)
				sum_total += second

			for k in functions:
				var third: int = second
				third = k.call(third)
				if third not in array_results:
					array_results.append(third)
					sum_total += third
	array_results.sort()
	return sum_total


func _interpret_commands() -> void:
	for i: String in array_commands:
		var length = i.length()
		match length:
			1:
				functions.append(
					func(x: int) -> int:
					if x == 0:
						return int(i)
					else:
						return x * 10 + int(i)
				)
			2:
				functions.append(
					func(x: int) -> int:
					if i[0] == "*":
						return x * int(i[1])
					else:
						return floori(x / float(i[1]))
				)
			3:
				functions.append(
					func(x: int) -> int:
					if x == 0:
						return 0

					var result: String = ""

					while x > 0:
						result = str(x % 8) + result
						x /= 8

					return int(result)
				)
			4:
				if i == "bksp":
					functions.append(
						func(x: int) -> int:
						return floori(x / 10.0)
					)
				else:
					functions.append(
						func(x: int) -> int:
						var a: String = i[0]
						var b: String = i[3]
						var number: String = str(x)
						number = number.replace(a, b)
						return int(number)
					)


func _read_commands(path: String) -> void:
	var file = FileAccess.open(path, FileAccess.READ)
	var commands: String = file.get_as_text()
	var string_commands := commands.split(" ")

	for i in string_commands:
		var x = i.remove_char(91)
		x = x.remove_char(93)
		x = x.strip_escapes()
		array_commands.append(x)
