class_name CardStateMachine
extends Node

@export var initial_state: CardState

var current_state: CardState

#For all possible states
var states := {}

func init(card: CardUI) -> void:
	print("Starting State Machine")
	for child in get_children():
		if child is CardState:
			states[child.state] = child
			child.transition_requested.connect(_on_transition_requested)
			child.card_ui = card

	if initial_state:
		initial_state.enter()
		current_state = initial_state


func on_input(event: InputEvent) -> void:
	if current_state:
		current_state.on_input(event)
	
func on_gui_input(event: InputEvent) -> void:
	if current_state:
		current_state.on_gui_input(event)
		
func on_mouse_entered() -> void:
	if current_state:
		current_state.on_mouse_entered()

func on_mouse_exited() -> void:
	if current_state:
		current_state.on_mouse_exited()
		
#Takes in a Specific CardState and an Intended State!
func _on_transition_requested(from: CardState, to: CardState.State) -> void:
	
	#Why do we need to verify the current state by taking it in as a variable as well?
	if from != current_state:
		return #Something messed up happened!
	var new_state: CardState = states[to]
	if not new_state: #'To' state does not exist yet or is invalid for some reason. 
		return
		
	if current_state:
		current_state.exit()

	new_state.enter()
	current_state = new_state
