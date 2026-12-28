extends Node

@export var rankingCapsules: Array[RankingCapsule]
@export var rankingPositionTextures : Array[TextureRect]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Escena Score start")
	SetRankingCapsules()

func SetRankingCapsules() -> void:
	
	var rankings : Dictionary[int, int] = ScoreManager.GetPlayersScoresInRanking()
	for i in 4:
		if(i<rankings.size()):
			rankingCapsules[i].show()
			rankingCapsules[i].SetPlayer(rankings.keys()[i])
			rankingPositionTextures[i].show()
			rankingPositionTextures[i].global_position = rankingCapsules[i].GetRankingTexturePosition()
		else:
			rankingCapsules[i].hide()
			rankingPositionTextures[i].hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
