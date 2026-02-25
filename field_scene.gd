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
func element_wise_multiplication(arr1: Array, arr2: Array) -> Array:
	for i in range(0, len(arr1)):
		arr1[i] = arr1[i] * arr2[i]
	return arr1
func ones(n: int) -> Array:
	var outbox = Array([1.0])
	outbox.resize(n)
	outbox.fill(1.0)
	return outbox
# Necessary Class Functions

## class-specific variables
var xlist = []
var ylist = []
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
## could be faster, but I am really trying to make it readable.
func get_displacement(current_position: Vector2) -> Vector2:
	var xvalue = scalar_multiply(current_position.x, ones(len(xlist)))
	xvalue = element_wise_addition(xvalue, xlist)
	xvalue = element_wise_multiplication(xvalue, xvalue)
	xvalue = dot_product(klist, xvalue)
	var yvalue = scalar_multiply(current_position.y, ones(len(ylist)))
	yvalue = element_wise_addition(yvalue, ylist)
	yvalue = dot_product(klist, yvalue)
	return Vector2(xvalue, yvalue)
	
## make a new frame and display it for all nodes
func create_new_frame(dt: float) -> void:
	for obj in self.get_children():
		obj.update_position( obj.position + get_displacement(obj.position) * dt)
	self.gather_link_locations()
	
func _ready():
	update_list_size()
	gather_link_locations()
	gather_link_strengths()
