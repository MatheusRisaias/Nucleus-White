extends CharacterBody2D

#Pistol - fácil
@export var speed : float = 400.0

var target_position
var despawn_time = 1.0

func _ready() -> void:
	despawn()
	
func _physics_process(delta: float) -> void:
	velocity = target_position * speed
	move_and_slide()
	
func despawn():
	await get_tree().create_timer(despawn_time).timeout
	queue_free()
	

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Enemies"):
		queue_free()
