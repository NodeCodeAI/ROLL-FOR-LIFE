extends Node2D
class_name player_hand
@onready var hand_frame: AnimatedSprite2D = $hand_frame
@onready var hand_mvt: AnimationPlayer = $hand_mvt
@onready var throw_point: Marker2D = $hand_frame/throw_point
@onready var dices_layer: Node2D = $"../dices_layer"
@onready var hand_area: Area2D = $hand_frame/hand_area
@onready var collision_shape_2d: CollisionShape2D = $hand_frame/hand_area/CollisionShape2D

var dice=preload("res://scenes/dice.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func open_hand():
	hand_frame.play("default")
	hand_frame.stop()
	hand_frame.frame=0
	
func pick_anim():
	hand_mvt.play("pick")
	
func throw_anim():
	hand_mvt.play("throw")
	
	
func generate_dice():
	collision_shape_2d.disabled=true
	for value in GameData.dice_count:
		var e = dice.instantiate()
		e.global_position = throw_point.global_position
		dices_layer.add_child(e)
		print(e.global_position)
		print(e.visible)
		print(e.scale)
		print(e.z_index)
	await get_tree().create_timer(1).timeout
	collision_shape_2d.disabled=false
		
	
func close_hand():
	hand_frame.play("default")
	hand_frame.stop()
	hand_frame.frame=1
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
