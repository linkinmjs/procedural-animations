extends Node2D

@onready var body: Line2D = $Body

@export var speed: float = 200.0
@export var radius: float = 10.0
@export var start_y: float = 200.0
@export var spacing: float = 2.0

var points: PackedVector2Array

func _ready() -> void:
	points = body.points
	for i in points.size():
		points[i] = Vector2(i * spacing, start_y)
	body.points = points

func _physics_process(delta: float) -> void:
	points = body.points

	var move := Input.get_vector("left", "right", "up", "down")
	if move != Vector2.ZERO:
		points[0] += move * speed * delta

	for i in range(1, points.size()):
		var diff := points[i] - points[i - 1]
		points[i] = points[i - 1] + diff.limit_length(radius)

	body.points = points
