extends CharacterBody2D

@onready var player: CharacterBody2D = $"../Player"

@export var speed := 100.0
@export var far_distance := 265.0 #distancia do player
@export var far_time_limit := 2.0 #segundos por fugir demais
@export var idle_attack_time := 5.0 #segundos parado no IDLE com o player longe demais

var state_time := 0.0
var far_time := 0.0
var can_follow : bool

#controle de estado
enum State {IDLE, FOLLOW, PREPARING, ATTACK_RANGE}
var state := State.IDLE

func _ready() -> void:
	state = State.IDLE

func _physics_process(delta: float) -> void:
	move_and_slide()
	var distance = global_position.distance_to(player.global_position)
	state_time += delta
	
	match state:
		State.IDLE:
			if state_time >= 1.0 and can_follow:
				changeState(State.FOLLOW)
			elif distance >= far_distance and state_time >= idle_attack_time:
				#implementar um estado de frustado e depois vai pra PREPARING
				changeState(State.PREPARING)
		State.FOLLOW:
			followPlayer()
			
			if distance >= far_distance:
				far_time += delta
			else:
				far_time = 0.0

			if far_time >= far_time_limit:
				changeState(State.PREPARING)
			elif state_time >= 4.0:
				changeState(State.PREPARING)
		State.PREPARING:
			if state_time >= 2.0:#tempo da animação
				changeState(State.ATTACK_RANGE)
			
		State.ATTACK_RANGE:
			if state_time >= 3.0: #tempo do ataque
				changeState(State.IDLE)
		

func changeState(new_state):
	state = new_state
	state_time = 0.0
	match state:
		State.IDLE:
			$AnimatedSprite2D.play("idle")
		State.PREPARING:
			velocity = Vector2.ZERO
			$AnimatedSprite2D.play("preparing_attack")
		State.ATTACK_RANGE:
			print("ataque em área")
	$Label.text = State.keys()[state]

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
		can_follow = true

func _on_range_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		can_follow = false
