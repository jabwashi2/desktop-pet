extends Node2D

enum petStates {IDLE, IDLE_LOOK, FALL_ASLEEP, SLEEP, WALK, ROLL, BALL} # treat like a dictionary
var petStatesList: Array = ["IDLE", "IDLE_LOOK", "FALL_ASLEEP", "SLEEP", "WALK", "ROLL", "BALL"]
var currentState = petStates.IDLE
var previousState
onready var animatedNode = get_node("ArmadilloSprite")
var currentTime: float = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	# player.connect("finished", self, "playNextAnim")
	pass

func _process(delta: float) -> void:
	currentTime += delta # updating currentTime variable
	
	# pet movement
#	animatedNode.global_position.x += 100 * delta
	
	# randomly changing state every 6 seconds
	if (currentTime >= currentTime - 6):
		previousState = currentState # save currentState as previousState
		var newState = petStates.values().pick_random()
#		var newState = petStatesList.find(petStatesList[randi() % petStates.size()])
#		print(petStates.values())
		print(newState)
#		print(petStates[newState])
		currentState = petStates.find_key(newState)
		currentTime = 0 # reset currentTime
	
	match petStates:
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
