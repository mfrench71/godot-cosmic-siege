extends Node2D

const BOTTOM_ALIEN = preload("res://alien.tscn") # the three kinds of alien, loaded once, ready to make copies of
const MIDDLE_ALIEN = preload("res://alien-middle.tscn")
const TOP_ALIEN = preload("res://alien-top.tscn")
const ROW_KINDS = [BOTTOM_ALIEN, BOTTOM_ALIEN, MIDDLE_ALIEN, MIDDLE_ALIEN, TOP_ALIEN] # the kind for each row, from the bottom, as in the arcade
const COLUMNS = 11 # the number of aliens in each row, as in the arcade
const ROWS = 5 # the number of rows of aliens
const SPACING = 16 # the number of pixels between the middles of neighbouring aliens, across and up
const STEP = 2 # pixels an alien moves in its turn, as in the arcade

var aliens = [] # every alien the grid made, in the order they were made: bottom-left first, along each row, then up
var next = 0 # the place in aliens of the alien whose turn is next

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

	# Find the next alien that hasn't been shot, as the arcade does
	var alien = null
	while not is_instance_valid(alien):
		alien = aliens[next]
		next += 1
		if next == aliens.size():
			next = 0 # past the last alien, so start again from the first
	alien.position.x += STEP
