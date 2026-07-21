extends Panel

var selected = false
var start_pos: Vector2
var mouse :Vector2

func _ready():
	start_pos = position
	await get_tree().process_frame
	pivot_offset = size / 2

	mouse_entered.connect(_on_hover)
	mouse_exited.connect(_on_unhover)
	
func _process(delta: float) -> void:
	mouse = get_global_mouse_position()
	if get_global_rect().has_point(mouse):
		var tween = create_tween()
		tween.parallel().tween_property(self, "scale", Vector2(1.4, 1.4), 0.15)
		#queue_free()
	else :
		var tween = create_tween()
		tween.parallel().tween_property(self, "scale", Vector2.ONE, 0.15)
func _on_hover():
	if selected:
		return

	var tween = create_tween()
	tween.parallel().tween_property(self, "scale", Vector2(1.1, 1.1), 0.15)

func _on_unhover():
	if selected:
		return

	var tween = create_tween()
	tween.parallel().tween_property(self, "scale", Vector2.ONE, 0.15)
