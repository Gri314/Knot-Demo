extends Control

var prefab = []

@onready var speed_diff: float

@onready var f = $"origin/Field Scene"
@onready var texter = $VBoxContainer/TextEdit
@onready var button = $VBoxContainer/Button
@onready var reset_button = $"VBoxContainer/Reset Button"
@onready var is_ready = false

@onready var n_input = $VBoxContainer/HBoxContainer/N_in
@onready var radius_input = $VBoxContainer/HBoxContainer/radius_in
@onready var lower_input = $VBoxContainer/HBoxContainer/lower_in
@onready var upper_input = $VBoxContainer/HBoxContainer/upper_in

func reset_prefab():
	prefab = []
	if len(f.get_children()) > 0:
		for obj in f.get_children():
			prefab.append(obj.position)

func _ready():
	reset_prefab()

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
	for i in range(0, len(temp_children)):
		temp_children[i].position = prefab[i]
	f.gather_link_locations()
	print("reset complete")

func random_points(N: int, radius = 1.0, krange = [-1, 1]):
	var location: Vector2
	var kpass: float
	var krand: float
	var tempcolor: Color
	for i in range(0, N):
		krand = randf()
		location = 2 * radius * Vector2(randf(), randf()) - Vector2(radius, radius)
		kpass = (krange[1] - krange[0])* krand - (krange[1] - krange[0])/2
		if krand > 0.5:
			tempcolor = Color(krand, 0, 0)
		elif krand < 0.5:
			tempcolor = Color(0, 0, 1-krand)
		else:
			tempcolor = Color(0, 0, 0)
		f.instantiate_link(location, kpass, tempcolor, 1)

func _on_random_pressed():
	for obj in f.get_children():
		obj.queue_free()
	random_points(int(n_input.text), float(radius_input.text), [float(lower_input.text), float(upper_input.text)])
	
	f.update_list_size()
	f.gather_link_locations()
	f.gather_link_strengths()
	
	reset_prefab()
	
	
	
	
	
	
	
	
	
