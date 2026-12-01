extends Node

const INPUT_PATH := "res://inputs/input1.txt"


func _ready() -> void:
	var result := solve(INPUT_PATH)
	print("Sum of the 3 most used IDs: ", result)


func solve(path: String) -> int:
	# Take the input
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		push_error("Could not open %s (error %d)" % [path, FileAccess.get_open_error()])
		return 0

	var counts := {}          # id -> how many times it appeared
	var top: Array[int] = []  # up to 3 ids, most used first

	# While iterating over it, keep track of the 3 most used IDs
	while not file.eof_reached():
		var line := file.get_line().strip_edges()
		if line.is_empty():
			continue

		var id := line.to_int()
		counts[id] = counts.get(id, 0) + 1

		if id in top:
			pass  # already in the top 3; its count changed, so re-sort below
		elif top.size() < 3:
			top.append(id)
		elif counts[id] > counts[top[-1]]:
			top[-1] = id  # beats the current 3rd place
		else:
			continue      # top 3 unchanged

		top.sort_custom(func(a, b): return counts[a] > counts[b])

	# Multiply the three most used IDs and return the result
	var total := 1
	for id in top:
		total *= id
	return total
