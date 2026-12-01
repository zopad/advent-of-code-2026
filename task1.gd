extends Node

const INPUT_PATH := "res://inputs/input1.txt"


func _ready() -> void:
	var result := solve(INPUT_PATH)
	print("Product of the 3 least used IDs: ", result)


func solve(path: String) -> int:
	# Take the input
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		push_error("Could not open %s (error %d)" % [path, FileAccess.get_open_error()])
		return 0

	# Count how many times each ID appears
	var counts := {}  # id -> how many times it appeared
	while not file.eof_reached():
		var line := file.get_line().strip_edges()
		if line.is_empty():
			continue
		var id := line.to_int()
		counts[id] = counts.get(id, 0) + 1

	# Find the 3 least used IDs (bottom[0] is the least used)
	var bottom: Array[int] = []
	for id in counts:
		if bottom.size() < 3:
			bottom.append(id)
		elif counts[id] < counts[bottom[-1]]:
			bottom[-1] = id  # less used than the current 3rd place
		else:
			continue
		bottom.sort_custom(func(a, b): return counts[a] < counts[b])

	if bottom.size() < 3:
		push_warning("Only %d distinct IDs in the input" % bottom.size())

	# Multiply the three least used IDs and return the result
	var product := 1
	for id in bottom:
		product *= id
	return product
