extends Node2D

var anchor: Vector2 = Vector2(200.0, 200.0)
var point: Vector2 = Vector2(200.0, 400.0)
var velocity: int = 200
@onready var body: Line2D = $Body
@export var radius: int = 10

func _ready() -> void:
	for i in range(0, body.points.size()):
		body.points[i] = Vector2(i*2, 200.0)

func _process(delta: float) -> void:
	var pts: PackedVector2Array = body.points
	
	var move: Vector2 = Vector2(
		Input.get_action_strength("right") - Input.get_action_strength("left"),
		Input.get_action_strength("down") - Input.get_action_strength("up")
	)
	
	if move != Vector2.ZERO:
		pts[0] += move*velocity*delta
	
	for i in range(1, pts.size()):
		pts[i] = pts[i-1] + (pts[i] - pts[i-1]).limit_length(radius)
		body.points = pts
