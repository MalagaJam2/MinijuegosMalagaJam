extends Node
@onready var roundController = get_node("../RoundController")
@export var pressSpaceToStartText: Control 
@export var ui: Control
var startTextShow: bool
@export var menuAudioPlayer : AudioStreamPlayer2D
@export var playerNamesInput : Array[LineEdit]

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	CheckStartGame()
	CheckMinimunPlayersToStart()

func CheckMinimunPlayersToStart() -> void:
	if not startTextShow:
		if PlayersController.GetPlayersCount() > 1:
			pressSpaceToStartText.show()
			startTextShow = true


func CheckStartGame() -> void:
	if(!InputController.GameInitialized and  Input.is_action_just_pressed("start_button") and (PlayersController.GetPlayersCount() > 1)):
		SetPlayersNames()
		roundController.CreateRound()
		ScoreManager.InitializeScores(PlayersController.GetCurrentPlayersIds())
		#Añadir espera para la transición
		
		InputController.GameInitialized = true
		
		TransitionController.MakeTransition(1,.3)
		await get_tree().create_timer(.4).timeout
		menuAudioPlayer.stop()
		
		ui.hide()
		MinigamesController.StartMinigames()
		SceneManager.LoadCurrentMinigame()
		PlayersController.SetPlayerButtonsState(false)

func SetPlayersNames() -> void:
	for playerIndex in playerNamesInput.size():
		PlayersController.SetPlayerNickName(playerIndex,playerNamesInput[playerIndex].text)
