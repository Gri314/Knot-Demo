extends Node2D

@export var initial_position = Vector2(0, 0)
@export var strength = 0.0
@export var visual_scale = 0.2
@export var visual_color = Color(1, 1, 1)
@export var is_fixed = false

func update_position(new_position: Vector2):
	if not is_fixed:
		self.position = new_position

func update_visuals(new_size: float, new_color: Color):
	self.scale = new_size * Vector2(1, 1)
	$debug_sprite.modulate = new_color
	
func _ready():
	update_position(initial_position)
	update_visuals(visual_scale, visual_color)
