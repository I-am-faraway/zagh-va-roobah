extends ParallaxBackground

@export var scroll_speed: float = 100.0

func _process(delta):
	for layer in get_children():
		if layer is ParallaxLayer:
			layer.motion_offset.x -= scroll_speed * delta * layer.motion_scale.x
