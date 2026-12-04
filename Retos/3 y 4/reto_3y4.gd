extends Control

enum ColorCost {
	RED,
	ORANGE,
	YELLOW,
	GREEN,
	BLUE,
	VIOLET,
}

const ROBOT_INSTRUCTIONS = "res://Retos/3 y 4/RobotInstructions.txt"

var current_colour: int = ColorCost.RED


func _ready() -> void:
	var file = FileAccess.open(ROBOT_INSTRUCTIONS, FileAccess.READ)
	var instructions = file.get_as_text()
	file.close()

	calculate_cost(instructions)
	rearrange_instructions(instructions)


func calculate_cost(instructions: String) -> void:
	var final_cost: int = 0
	for i in instructions:
		if i == "\n":
			continue

		var new_colour: int
		match i:
			"r": new_colour = ColorCost.RED
			"o": new_colour = ColorCost.ORANGE
			"y": new_colour = ColorCost.YELLOW
			"g": new_colour = ColorCost.GREEN
			"b": new_colour = ColorCost.BLUE
			"v": new_colour = ColorCost.VIOLET

		final_cost += new_colour - current_colour + 6 if new_colour <= current_colour else new_colour - current_colour
		current_colour = new_colour
	print("Final cost: ", final_cost)


func rearrange_instructions(instructions: String) -> void:
	var colours_array: Dictionary = { "r": 0, "v": 0, "b": 0, "g": 0, "y": 0, "o": 0, }
	for i in instructions:
		if i == "\n":
			continue
		colours_array[i] += 1

	var final_cost: int = 0
	current_colour = ColorCost.RED
	for colour in colours_array.keys():
		if not colours_array[colour]:
			continue

		var new_colour: int
		match colour:
			"r": new_colour = ColorCost.RED
			"o": new_colour = ColorCost.ORANGE
			"y": new_colour = ColorCost.YELLOW
			"g": new_colour = ColorCost.GREEN
			"b": new_colour = ColorCost.BLUE
			"v": new_colour = ColorCost.VIOLET

		if new_colour != current_colour:
			if new_colour < current_colour:
				final_cost += new_colour - current_colour + 6
			else:
				final_cost += new_colour - current_colour
			current_colour = new_colour
			colours_array[colour] -= 1

		final_cost += colours_array[colour] * 6

	print("Final cost rearranged: ", final_cost)
