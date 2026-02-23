extends Node2D
class_name Field

## functions necessary for lin alg (since godot cannot be bothered, apparently)
func dot_product(arr1: Array, arr2: Array) -> float:
	
	if arr1.size() != arr2.size():
		print("Error: dot_product finds these arrays to be different sizes.")
		return INF
	var outbox: float
	for i in range(0, len(arr1)):
		outbox = outbox + arr1[i]*arr2[i]
	return outbox
func scalar_multiply(scalar: float, arr: Array) -> Array:
	for i in range(0, arr.size()):
		arr[i] = arr[i] * scalar
	return arr
func element_wise_addition(arr1: Array, arr2: Array) -> Array:
	if arr1.size() != arr2.size():
		print("Error: element_wise_addition believes these arrays to be of different sizes.")
		return []
	for i in range(0, arr1.size()):
		arr1[i] = arr1[i] + arr2[i]
	return arr1
func ones(n: int) -> Array:
	var outbox = Array([0])
	outbox.resize(n)
	outbox.fill(0.0)
	return outbox
# Necessary Class Functions

## class-specific variables
var xlist = []
var xlist2 = []
var ylist = []
var ylist2 = []
var klist = []

## are all the links accounted for?
func update_list_size() -> void:
	var length = len(self.get_children())
	xlist.resize(length)
	ylist.resize(length)
	klist.resize(length)

## creating a new link
func instantiate_link(initial_position: Vector2, strength: float, color = Color(1, 1, 1), size = 1):
	var link_asset = load("res://link.tscn")
	var link_instance = link_asset.instantiate()
	self.add_child(link_instance)
	link_instance.update_visuals(size, color)
	link_instance.strength = strength
	link_instance.position = initial_position

## get the position of every link
func gather_link_locations() -> void:
	var children = self.get_children()
	for i in len(children):
		xlist[i] = children[i].position.x
		ylist[i] = children[i].position.y

## get the strengths of every link
func gather_link_strengths() -> void:
	var children = self.get_children()
	for i in range(0, len(children)):
		klist[i] = children[i].strength

# Live Field Runtime
## Do THE equation ... how do I know where I will go, if I know where I am?
func get_displacement(current_position: Vector2) -> Vector2:
	return Vector2(1, 2)

func _ready():
	update_list_size()
	gather_link_locations()
	gather_link_strengths()
