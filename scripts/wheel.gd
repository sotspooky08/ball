extends Control

const core: Vector2 = Vector2(0,0)
const radius: float = 100
const numBalls:float = 8

var ball = preload("res://scenes/ball.tscn")
var balls: Array = []
var interval = (2*PI)/numBalls
var swaptween: Tween


var rot_angle:float = 0.0:
	set(value):
		rot_angle = fposmod(value,2*PI)
		update_balls()
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(numBalls):
		var ball_instance = ball.instantiate()
		balls.append(ball_instance)
		add_child(ball_instance)
	
	update_balls()
func update_balls()->void:
	var angle = (2*PI/numBalls)
	for i in range(balls.size()):
		balls[i].position = Vector2(
			core.x + cos((i*angle) +PI/2 +rot_angle)* radius *2.5,
			core.y + sin((i*angle) +PI/2 +rot_angle)* radius *0.4
			)
func rotate(dir:float)->void:
	if swaptween and swaptween.is_running():
		return
	swaptween = create_tween()
	swaptween.tween_property(self,"rot_angle",rot_angle+dir,0.2)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("scroll_up"):
		rotate(interval)
	if Input.is_action_just_pressed('scroll_down'):
		rotate(-interval)
	
	
