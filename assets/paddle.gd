extends StaticBody2D
class_name Paddle

@onready var max_speed := 500.0

@export var up_action: String
@export var down_action: String


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _physics_process(delta: float) -> void:
	#var direction := Vector2(0, 0)
	
	#direction.y = Input.get_axis(up_action, down_action)
	#velocity = direction * max_speed
	#move_and_slide()
	
func _physics_process(delta: float) -> void:
	var direction = 0
	
	if Input.is_action_pressed(up_action):
		direction -= 1
	if Input.is_action_pressed(down_action):
		direction += 1
	
	position.y += direction * max_speed * delta
	
	
