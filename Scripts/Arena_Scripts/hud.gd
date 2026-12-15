extends CanvasLayer

@export var heart_full: Texture2D
@export var heart_empty: Texture2D

@onready var player: CharacterBody2D = $"../Player"
@onready var hearts: HBoxContainer = $HBoxContainer

func _ready() -> void:
	player.lifes_player.connect(update_life)
	update_life(player.count_life)

func update_life(count_lifes: int) -> void:
	for i in hearts.get_child_count():
		var heart := hearts.get_child(i) as TextureRect
		heart.texture = heart_full if i < count_lifes else heart_empty
