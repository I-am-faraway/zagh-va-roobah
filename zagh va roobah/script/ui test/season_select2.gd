extends Control

@onready var container = $Control/VHSContainer
var current_index := 0
var spacing := 1000
var is_snaping: bool = false
func _ready():
	for i in range(container.get_child_count()):
		container.get_child(i).position.x = i * spacing

func _on_areaL_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventScreenTouch and event.pressed:
		current_index = max(current_index - 1, 0)
		apply_carousel()

func _on_areaR_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventScreenTouch and event.pressed:
		current_index = min(current_index + 1, container.get_child_count() - 1)
		apply_carousel()

func apply_carousel():
	is_snaping = true
	var target_x = -current_index * spacing
	var tween = create_tween()
	tween.tween_property(
		container,
		"position:x",
		target_x,
		0.4
	).set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_QUART)
	await tween.finished
	is_snaping = false

func _process(_delta):
	var center_x = get_viewport_rect().size.x / 2
	for child in container.get_children():
		var screen_x = child.global_position.x
		var distance = abs(screen_x - center_x)
		var t = clamp(distance / spacing, 0.0, 1.0)
		var scale_value = lerp(1.0, 0.75, t)
		child.scale = Vector2.ONE * scale_value
