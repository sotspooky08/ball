extends Control

const core: Vector2 = Vector2(0,0)
const radius: float = 100
const numBalls:float = 8

var ball = preload("res://scenes/ball.tscn")
var balls: Array = []
var interval = (2*PI)/numBalls

var swapping:bool = false
var swapduration: float =0.2
var time_elapsed:float =0.0
var preswap_angle:float = 0.0
var target_angle: float = 0.0

var rot_angle:float = 0.0:
	set(value):
		rot_angle = value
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
func rotate(dir:String)->void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("scroll_up"):
		target_angle+=interval
		swapping=true
	if Input.is_action_just_pressed('scroll_down'):
		target_angle-=interval
		swapping=true
	if swapping:
		time_elapsed +=delta
		
		var t = clampf(time_elapsed/swapduration, 0.0,1.0)
		rot_angle = lerp(preswap_angle,target_angle,t)
		
		if t>=1.0:
			time_elapsed=0
			target_angle=0
			swapping = false
	
	
