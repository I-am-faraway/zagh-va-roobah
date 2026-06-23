extends TextureButton

var loop_anim: Tween

func _ready():
	pivot_offset = size / 2
	loop_tween()

func loop_tween():
	loop_anim = create_tween()
	loop_anim.set_loops()
	loop_anim.tween_property(self, "scale", Vector2(1.1, 1.1), 1).set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_QUAD)
	loop_anim.tween_property(self, "scale", Vector2.ONE, 1).set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_QUAD)

func _on_pressed():
	var press_anim = create_tween()
	var current_scale = scale
	press_anim.tween_property(self, "scale", Vector2(0.98, 0.98), 0.2).set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_QUAD)
	press_anim.tween_property(self, "scale", current_scale, 0.4).set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_QUAD)
	press_anim.play()
	loop_anim.stop()
	await press_anim.finished
	loop_anim.play()
