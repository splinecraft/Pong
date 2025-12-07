extends CharacterBody2D
class_name Ball

signal hit_ball

@onready var START_POS := Vector2(get_viewport_rect().size.x / 2, get_viewport_rect().size.y / 2)
@onready var _audio_player: AudioStreamPlayer2D = $AudioStreamPlayer2D

var _sounds: Array[AudioStream] = [
	preload("res://assets/wall_hit.ogg"),
	preload("res://assets/collect.ogg"),
]

const rand_choice: Array[int] = [-1, 1]
var ball_velocity := Vector2(300, 225)
var speed_increase_factor := 1.05

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position = START_POS
	velocity = randomize_start()
	hit_ball.connect(_on_hit_ball)

func randomize_start() -> Vector2:
	return Vector2(ball_velocity.x * rand_choice.pick_random(), ball_velocity.y * rand_choice.pick_random())

func _on_hit_ball(sound) -> void:
	_audio_player.stream = _sounds[sound]
	_audio_player.play()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	position += velocity * delta
	move_and_slide()
	
	if get_last_slide_collision():
		var collider = get_last_slide_collision().get_collider()
		if collider is Wall:
			velocity.y = -velocity.y 
			hit_ball.emit(0)
			velocity *= speed_increase_factor
		elif collider is Paddle:
			velocity.x = -velocity.x
			hit_ball.emit(1)
			velocity *= speed_increase_factor
		elif collider is Goal:
			position = START_POS
			velocity = randomize_start()
			
			
		
