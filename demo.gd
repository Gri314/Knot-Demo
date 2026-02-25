extends Control

var prefab = []

@onready var speed_diff: float

@onready var f = $"origin/Field Scene"
@onready var texter = $VBoxContainer/TextEdit
@onready var button = $VBoxContainer/Button
@onready var reset_button = $"VBoxContainer/Reset Button"
@onready var is_ready = false

func _ready():
	## get random points
	random_points(10, 1, [-1, 1])
	
	for obj in f.get_children():
		prefab.append(obj.position)

func _process(delta):
	if is_ready:
		f.create_new_frame(delta * speed_diff)

func _on_button_pressed():
	is_ready = not is_ready

func _on_text_edit_text_changed():
	speed_diff = float(texter.text)

func _on_reset_button_pressed():
	is_ready = false
	var temp_children = f.get_children()
	for i in range(0, len(prefab)):
		temp_children[i].position = prefab[i]
	print("reset complete")

func random_points(N: int, radius = 1.0, krange = [-1, 1]):
	var location: Vector2
	var kpass: float
	var krand = randf()
	var tempcolor: Color
	for i in range(0, N):
		location = radius * Vector2(randf(), randf())
		kpass = (krange[1] - krange[0])*(krand - 0.5)
		if krand > 0.5:
			tempcolor = Color(krand, 0, 0)
		elif krand < 0.5:
			tempcolor = Color(0, krand, 0)
		else:
			tempcolor = Color(0, 0, 0)
		f.instantiate_link(location, kpass, tempcolor, 1)
		
	
	
	
	
	
	
	
