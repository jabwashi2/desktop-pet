extends Node2D

onready var timer: Timer = $Timer

enum petStates {IDLE, IDLE_LOOK, FALL_ASLEEP, SLEEP, WALK, ROLL, BALL} # treat like a dictionary
var enumIndices: Array = [0, 1, 2, 4, 5, 6]
var currentState = petStates.IDLE
var previousState
onready var animatedNode = get_node("ArmadilloSprite")
var currentTime: float = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	timer.wait_time = 6
	timer.autostart = true
	timer.one_shot = false
	print(timer.wait_time)
	pass

func _process(delta: float) -> void:
	# currentTime += delta # updating currentTime variable
	
	match currentState:
		petStates.IDLE:
			animatedNode.play("idle - standing")
		petStates.IDLE_LOOK:
			animatedNode.play("idle - look around")
		petStates.FALL_ASLEEP:
			animatedNode.play("fall asleep")
			
		petStates.SLEEP:
			animatedNode.play("sleeping")
		petStates.WALK:
			animatedNode.play("walking")
		petStates.ROLL:
			animatedNode.play("rolling")
		petStates.BALL:
			animatedNode.play("rolled up")
	
func playNextAnim():
	pass



func _on_Timer_timeout():
	print("timed out!")
	previousState = currentState # save currentState as previousState
	var newState = enumIndices.pick_random()
	currentState = newState
	print(currentState)
