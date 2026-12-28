extends Node
class_name MinigameReadyButton

var playerId : int
@export var nickName : Label
@export var readyTexture : Control
@export var buttonSpriteRelease : Sprite2D
@export var buttonSpritePressed : Sprite2D
var buttonPressed :bool

func Initialize(id:int) -> void:
	readyTexture.hide()
	buttonSpriteRelease.show()
	buttonSpritePressed.hide()
	nickName.text = PlayersController.GetPlayerNickName(id)

func Pressed() -> void:
	readyTexture.show()
	buttonSpriteRelease.hide()
	buttonSpritePressed.show()
	buttonPressed = true
