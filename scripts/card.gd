extends TextureRect
var base_z_index: int
var base_position:Vector2
var selected = false
var start_pos: Vector2
var dragging := false
var drag_offset := Vector2.ZERO
@export var can_drop := false
@onready var card_anim: AnimationPlayer = $card_anim

var can_move_back:bool=false

func _ready():
	
	base_z_index = z_index
	start_pos = position

	pivot_offset = size / 2

	mouse_entered.connect(_on_hover)
	mouse_exited.connect(_on_unhover)
	
	await get_tree().create_timer(1).timeout
	base_position=global_position
	
	
func _gui_input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			card_anim.play("transparent")
			dragging = true
			drag_offset = get_global_mouse_position() - global_position
		else:
			card_anim.play("VISIBLE")
			dragging = false
			can_move_back=true

			if can_drop:
				queue_free()
			
func move_back():
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_QUAD)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "global_position", base_position, 0.4)
	await tween.finished
	
func _on_hover():
	if selected:
		return
	z_index = 100
	var tween = create_tween()
	tween.parallel().tween_property(self, "scale", Vector2(1.1, 1.1), 0.15)

func _on_unhover():
	if selected:
		return
	z_index = base_z_index
	var tween = create_tween()
	tween.parallel().tween_property(self, "scale", Vector2.ONE, 0.15)

func _process(delta):
	
	if dragging:
		global_position = get_global_mouse_position() - drag_offset
	elif !dragging and can_move_back:
		move_back()
