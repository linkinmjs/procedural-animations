extends Node2D

@onready var body: Line2D = $Body

@export var speed: float = 200.0
@export var radius: float = 10.0
@export var start_y: float = 200.0
@export var spacing: float = 2.0

func _ready() -> void:
	var pts := body.points
	for i in pts.size():
		pts[i] = Vector2(i * spacing, start_y)
	body.points = pts

func _physics_process(delta: float) -> void:
	var pts := body.points

	var move := Input.get_vector("left", "right", "up", "down")
	if move != Vector2.ZERO:
		pts[0] += move * speed * delta

	for i in range(1, pts.size()):
		var diff := pts[i] - pts[i - 1]
		pts[i] = pts[i - 1] + diff.limit_length(radius)

	body.points = pts
