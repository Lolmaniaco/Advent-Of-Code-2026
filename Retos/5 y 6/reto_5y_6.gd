extends Control

const TREES_ARRAGEMENT = "res://Retos/5 y 6/trees_arragement.txt"


func _ready() -> void:
	var file = FileAccess.open(TREES_ARRAGEMENT, FileAccess.READ)
	var trees_array = []
	while not file.eof_reached():
		trees_array.append(file.get_line())

	count_squares(trees_array)


func count_squares(forest: Array) -> void:
	var squares: int = 0
	for i in forest.size():
		var tree_positions: Array = []
		for k in forest[i].length():
			if forest[i][k] == "#":
				tree_positions.append(k)

		var aux_tree = tree_positions.duplicate_deep()
		for tree in tree_positions:
			aux_tree.erase(tree)
			for j in aux_tree:
				var distance = j - tree
				var max_length = forest[i].length()
				if i + distance >= max_length:
					continue
				if forest[i + distance][tree] == "#" and forest[i + distance][j] == "#":
					squares += 1

	print("SQUARES: ", squares)


func count_diagonal_squares(forest) -> void:
	var squares: int = 0
	var tree_positions: Array = []
	for i in forest.size():
		for j in forest[i].length():
			if forest[i][j] == "#":
				tree_positions.append(Vector2(i, j))

	for tree in tree_positions:
		pass
