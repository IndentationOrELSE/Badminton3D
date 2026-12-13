extends CharacterBody3D

const SPEED = 4.5
const HOME = Vector3(0, 1.08, -6)
const HIT_FORCE = 15
const HIT_COOLDOWN = 6

@export var shuttle: RigidBody3D
@onready var hit_range: Area3D = $RacketRange
var cooldown := 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if cooldown > 0:
		cooldown -= delta
	var target := HOME
	if (shuttle.in_play) && (shuttle.global_position.z < 1):
		# x between 3 and -3
		# z between 0 and 7
		target = Vector3(
			clamp(shuttle.global_position.x, -3, 3),
			0.1,
			clamp(shuttle.global_position.z, 0, 7)
		)
		
