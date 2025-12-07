extends Area2D
class_name Goal

@onready var points : int = 0
@onready var audio_player: AudioStreamPlayer2D = $AudioStreamPlayer2D

@export var player_points: RichTextLabel = null
var ball_scene = preload("res://assets/ball.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_exited.connect(score_point)
	player_points.text = str(points)


func score_point(body: Node) -> void:
	if body is Ball:
		audio_player.play()
		points += 1
		player_points.text = str(points)
		body.queue_free()
		var ball = ball_scene.instantiate()
		get_tree().root.add_child(ball)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
