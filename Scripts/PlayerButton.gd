extends Node2D
class_name PlayerButton

@export var buttonColor : Color
@export var buttonSprite : Sprite2D
@export var pressedButton : Node2D
@export var releasedButton : Node2D
@export var playerNameInput: Control
@export_range(0,3) var playerId: int = 0
var playerSelected: bool = false

func _ready() -> void:
	if not PlayersController.PlayerSelectionChangeState.is_connected(SetButtonState):
		PlayersController.PlayerSelectionChangeState.connect(SetButtonState)
	SetButtonState(true)
	
	
func ButtonPressed(playerIdPressed: int) -> void:
	if(playerIdPressed == playerId):
		PlayerButtonPressed()
		
func ButtonReleased(playerIdPressed : int) -> void:
	if(playerIdPressed == playerId):
		PlayerButtonReleased()

func SetButtonState(state:bool) -> void:
	print("Se ha puesto el estado del botón en: ", state)
	if(state):
		show()
		if not InputController.playerButtonPressed.is_connected(ButtonPressed):
			InputController.playerButtonPressed.connect(ButtonPressed)
			InputController.playerButtonReleased.connect(ButtonReleased)
	else:
		hide()
		if InputController.playerButtonPressed.is_connected(ButtonPressed):
			InputController.playerButtonPressed.disconnect(ButtonPressed)
			InputController.playerButtonReleased.disconnect(ButtonReleased)
			

func PlayerButtonPressed() -> void:
	releasedButton.hide()
	pressedButton.show()
	
	if(not playerSelected):
		PlayersController.PlayerSelect(playerId)
		playerSelected = true
		buttonSprite.modulate = buttonColor
		playerNameInput.show()
		print("Jugador ",playerId, " ha pulsado el botón en el inicio")
	else:
		print("Jugador ",playerId, " ha pulsado el botón en el inicio")

func PlayerButtonReleased() -> void:
	releasedButton.show()
	pressedButton.hide()
