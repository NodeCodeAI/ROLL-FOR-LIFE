extends RigidBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@export var throw_force := 600.0
@export var torque_force := 250.0
@export var final_position:Node2D
@onready var dice_sound: AudioStreamPlayer2D = $dice_sound
@onready var woosh_sound: AudioStreamPlayer2D = $woosh_sound
@onready var pop_sound: AudioStreamPlayer2D = $pop_sound
@onready var anim: AnimationPlayer = $anim
@onready var perfect_particle: CPUParticles2D = $perfect_particle
@onready var juice_anim: AnimationPlayer = $juice_anim
@onready var sparkle_sound: AudioStreamPlayer2D = $sparkle_sound
@onready var label: Label = $Label

var play_woosh_once:bool=true
var play_pop_once:bool=true
var play_sparkle_once:bool=true
var juice:bool=true

@export var amplitude := 0.35
@export var damping := 8.0
@export var frequency := 20.0
var time := 0.0
var animating := false

var wait_time:float
var animation_frame:int
var result:int




func _ready():
	GameData.dices.append(self)
	animated_sprite_2d.play("dice_roll")
	randomize()
	wait_time=randf_range(0.6,0.8)
	animation_frame=randi_range(0,5)
	result=animation_frame+1
	GameData.numbers_played.append(result)
	throw_dice()

func _process(delta):
	if !animating:
		return
	time += delta
	var s = 1.0 + amplitude * exp(-damping * time) * cos(frequency * time)
	scale = Vector2.ONE * s
	# Arrêt de l'animation
	if time > 0.5:
		scale = Vector2.ONE
		animating = false
		
		
func punch_scale():
	
	if play_pop_once:
		play_pop_once=false
		pop_sound.play()
	time = 0.0
	animating = true
	
func trigger_juice(result):
	if juice :
		juice=false
		label.text=str(result)
		anim.play("show_number")
		await get_tree().create_timer(1.2).timeout
		anim.play("hide_number")
		
	else: return
	

	
	
	
	
func move_to(target: Vector2):
	if play_woosh_once:
		play_woosh_once=false
		woosh_sound.play()
	freeze = true
	rotation=0
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_QUAD)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "global_position", target, 0.4)
	await tween.finished
	
	freeze = false
	await punch_scale()
	await get_tree().create_timer(0.2).timeout
	trigger_juice(result)
	if result==6:
		if play_sparkle_once:
			play_sparkle_once=false
			sparkle_sound.play()
			juice_anim.play("light_up")
			perfect_particle.emitting=true
		
	
	
func throw_dice():
	dice_sound.play()
	# Direction aléatoire
	var direction = Vector2.from_angle(randf_range(0.0, TAU))

	# Intensité légèrement variable
	var force = direction * randf_range(throw_force * 0.8, throw_force * 1.2)

	# Applique une impulsion
	apply_central_impulse(force)

	# Rotation aléatoire
	apply_torque_impulse(randf_range(-torque_force, torque_force))
	await get_tree().create_timer(wait_time).timeout
	match animation_frame :
		0:animated_sprite_2d.play("dice_result");animated_sprite_2d.stop();animated_sprite_2d.frame=animation_frame
		1:animated_sprite_2d.play("dice_result");animated_sprite_2d.stop();animated_sprite_2d.frame=animation_frame
		2:animated_sprite_2d.play("dice_result");animated_sprite_2d.stop();animated_sprite_2d.frame=animation_frame
		3:animated_sprite_2d.play("dice_result");animated_sprite_2d.stop();animated_sprite_2d.frame=animation_frame
		4:animated_sprite_2d.play("dice_result");animated_sprite_2d.stop();animated_sprite_2d.frame=animation_frame
		5:animated_sprite_2d.play("dice_result");animated_sprite_2d.stop();animated_sprite_2d.frame=animation_frame
	linear_velocity = Vector2.ZERO
	angular_velocity = 0.0
	GameData.roll_finished.append(true)


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("hand"):
		queue_free()
