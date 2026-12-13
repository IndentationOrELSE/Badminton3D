extends CharacterBody3D

const SPEED := 4.5
const HOME := Vector3(0, 1.08, -6)
const HIT_FORCE := 15
const HIT_COOLDOWN := 0.6

@export var shuttle: RigidBody3D
@onready var hit_range: Area3D = $RacketRange
var cooldown := 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if cooldown > 0.0:
		cooldown = max(cooldown - delta, 0.0)
	if not is_on_floor():
		velocity.y -= 9.8 * delta
	var target := HOME
	if shuttle != null and (shuttle.in_play):
		# x between 3 and -3
		# z between 0 and 7
		target = Vector3(
			clamp(shuttle.global_position.x, -3.2, 3.2),
			global_position.y,
			clamp(shuttle.global_position.z, -7.5, -3)
		)
	var to_target := target - global_position
	to_target.y = 0.0
	
	if to_target.length() > 0.2:
		var move_dir := to_target.normalized()
		velocity.x = move_dir.x * SPEED
		velocity.z = move_dir.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0.0, SPEED)
		velocity.z = move_toward(velocity.z, 0.0, SPEED)
	
	move_and_slide()
	
	if cooldown <= 0.0:
		_try_hit_shuttle()

func _try_hit_shuttle() -> void:
	if shuttle == null or not shuttle.in_play:
		return
	
	for body in hit_range.get_overlapping_bodies():
		if body == shuttle:
			var aim_point := Vector3(randf_range(-2.5, 2.5), 1.6, randf_range(2.0, 6.0))
			var hit_dir := (aim_point - shuttle.global_position).normalized()
			shuttle.apply_hit(hit_dir, HIT_FORCE, "opponent")
			cooldown = HIT_COOLDOWN
			break
