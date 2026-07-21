extends Node
var dice_count=2
var dices: Array[Node2D] = []
var roll_finished=[]
var numbers_played=[]
#la position des dé apres le lancé
var pos_array=[]

var current_state=STATE.PAUSE
enum STATE {
	PAUSE,
	LANCEMENT,
	LANCEMENT_TERMINE
}










func check_dices_states():
	if dices.size()==roll_finished.size() :
		current_state=STATE.LANCEMENT_TERMINE
	if dices.size()==roll_finished.size() and current_state==STATE.LANCEMENT_TERMINE:
		current_state=STATE.PAUSE
		var count=0
		for dice in dices:
			dice.move_to(pos_array[count])
			print(pos_array[count])
			count+=1
			await get_tree().create_timer(0.3).timeout
		dices.clear()
		roll_finished.clear()
			
			
func new_throw():
	for dice in dices:
		dice.queue_free()
	dices.clear()
	roll_finished.clear()
	
		
			
		







func _physics_process(delta: float) -> void:
	check_dices_states()
	if Input.is_action_just_pressed("quitter"):
		get_tree().quit()
