extends Control

const TREES_ARRAGEMENT = "res://Retos/5 y 6/trees_arragement.txt"


func _ready() -> void:
	var file = FileAccess.open(TREES_ARRAGEMENT, FileAccess.READ)
	var trees_array = []
	while not file.eof_reached():
		trees_array.append(file.get_line())

	count_diagonal_squares(trees_array)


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

	print("Squares: ", squares)


func count_diagonal_squares(forest) -> void:
	var squares: int = 0
	var tree_positions: Array = []
	for i in forest.size():
		for j in forest[i].length():
			if forest[i][j] == "#":
				tree_positions.append(Vector2(i, j))

	for tree in tree_positions:
		for another_tree in tree_positions:
			if tree == another_tree:
				continue

			if another_tree.x < tree.x or another_tree.y <= tree.y:
				continue

			var x_phase: int = another_tree.x - tree.x
			var y_phase: int = another_tree.y - tree.y

			var point_3 = Vector2(tree.x + y_phase, tree.y - x_phase)
			var point_4 = Vector2(another_tree.x + y_phase, another_tree.y - x_phase)

			if point_3 in tree_positions and point_4 in tree_positions:
				squares += 1

	print("Shifted squares: ", squares)
