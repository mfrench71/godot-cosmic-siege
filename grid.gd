extends Node2D

const BOTTOM_ALIEN = preload("res://alien.tscn") # the three kinds of alien, loaded once, ready to make copies of
const MIDDLE_ALIEN = preload("res://alien-middle.tscn")
const TOP_ALIEN = preload("res://alien-top.tscn")
const ROW_KINDS = [BOTTOM_ALIEN, BOTTOM_ALIEN, MIDDLE_ALIEN, MIDDLE_ALIEN, TOP_ALIEN] # the kind for each row, from the bottom
const COLUMNS = 11 # the number of aliens in each row
const ROWS = 5 # the number of rows of aliens
const SPACING = 16 # the number of pixels between the middles of neighbouring aliens, across and up
const STEP = 2 # pixels an alien moves in its turn
const LAST_STEP = 3 # the last alien's step to the right
const DROP = 8 # the number of pixels the grid moves down when it reaches an edge

var aliens = [] # every alien the grid made, in the order they were made: bottom-left first, along each row, then up
var next = 0 # the place in aliens of the alien whose turn is next
var move = Vector2(STEP, 0) # how far each alien moves in its turn, in this round
var next_move = Vector2(STEP, 0) # how far they'll move in the next round; the edges change it
var picture = 0 # which of its two pictures each alien shows: 0 or 1

# Godot runs this once, when the grid is added to the game
func _ready():
	for row in range(ROWS):
		for column in range(COLUMNS):
			var alien = ROW_KINDS[row].instantiate()
			alien.position = Vector2(column * SPACING, -row * SPACING)
			add_child(alien)
			aliens.append(alien)

# Godot runs this once every tick: a steady 60 times a second
func _physics_process(_delta):
	if get_child_count() == 0:
		return # every alien has been shot, so there's nothing to move

	# Find the next alien that hasn't been shot
	var alien = null
	while not is_instance_valid(alien):
		if next == 0:
			move = next_move # a new round starts, so every alien moves the new way in it
			next_move.y = 0 # only the first round after an edge goes down
			picture = 1 - picture # a new round, so the other picture
		alien = aliens[next]
		next += 1
		if next == aliens.size():
			next = 0 # past the last alien, so start again from the first
	alien.position += move
	alien.get_node("Sprite2D").frame = picture

# Godot runs this when an alien reaches the right edge
func _on_right_edge_area_entered(_area: Area2D) -> void:
	next_move = Vector2(-STEP, DROP) # in the next round, go left and down

# Godot runs this when an alien reaches the left edge
func _on_left_edge_area_entered(_area: Area2D) -> void:
	if get_child_count() == 1:
		next_move = Vector2(LAST_STEP, DROP) # the last alien goes right faster
	else:
		next_move = Vector2(STEP, DROP)
