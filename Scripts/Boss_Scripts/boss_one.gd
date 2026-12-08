extends CharacterBody2D

@onready var player: CharacterBody2D = $"../Player"

@export var speed := 100.0

var can_follow : bool

func _physics_process(delta: float) -> void:
	followPlayer()
	move_and_slide()



#range de detectar jogador e começar a segui-lo
func followPlayer():
	if can_follow:
		$AnimatedSprite2D.play("run")
		var direction = global_position.direction_to(player.global_position)
		if player.global_position.x > global_position.x:
			$AnimatedSprite2D.flip_h = true
		else: $AnimatedSprite2D.flip_h = false
		
		velocity = direction * speed
	else: 
		velocity = Vector2.ZERO
		$AnimatedSprite2D.play("idle")

func _on_range_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		followPlayer()
		can_follow = true

func _on_range_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		can_follow = false
