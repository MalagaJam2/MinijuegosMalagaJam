extends Control
class_name RankingCapsule

@export var playerNameText : Label
@export var playerScoreText : Label
@export var playerColor: ColorRect
@export var playerPositionTexture : TextureRect

func SetPlayer(playerId:int) -> void:
	playerNameText.text = PlayersController.GetPlayerNickName(playerId)
	playerScoreText.text = str(ScoreManager.GetPlayerScore(playerId))
	playerColor.color = PlayersController.GetPlayerColor(playerId)

func GetRankingTexturePosition() -> Vector2:
	return playerPositionTexture.global_position
