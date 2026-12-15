extends Node2D

@export_category("Armas")
@export var armas : Array[PackedScene]

@onready var player: CharacterBody2D = $Player

func _ready() -> void:
	GlobalData.arena = self
	var arma_random = armas.pick_random()
	player.equipar_arma(arma_random)
	if arma_random == armas[0]:
		$HUD/HBoxContainer2/IconPistol.visible = true
		$Label.text = "Pistola" + " - " + "Fácil"
	elif arma_random == armas[1]:
		$HUD/HBoxContainer2/BazucaIcon.visible = true
		$Label.text = "Bazuca" + " - " + "Normal"
	elif arma_random == armas[2]:
		$HUD/HBoxContainer2/KnifeIcon.visible = true
		$Label.text = "Faca" + " - " + "Difícil"
