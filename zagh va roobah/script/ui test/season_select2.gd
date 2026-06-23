extends Control

@onready var container = $Control/VHSContainer
var current_indx := 0
var spacing := 1000

func _ready():
	for i in range(container.get_child_count()):
		container.get_child(i).position.x = i * spacing

func _on_areaL_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventScreenTouch and event.pressed:
		current_indx = max(current_indx - 1, 0)
		apply_carousel()

func _on_areaR_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventScreenTouch and event.pressed:
		current_indx = min(current_indx + 1, container.get_child_count() - 1)
		apply_carousel()

func apply_carousel():
	var center_x = 0
	var target_x = center_x - current_indx * spacing
	create_tween().tween_property(
		container,
		"position:x",
		target_x,
		0.4
	).set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_QUART)

func _process(_delta):
	var center_x = get_viewport_rect().size.x / 2
	for child in container.get_children():
		var screen_x = child.global_position.x
		var distance = abs(screen_x - center_x)
		var t = clamp(distance / spacing, 0.0, 1.0)
		var scale_value = lerp(1.0, 0.75, t)
		child.scale = Vector2.ONE * scale_value
