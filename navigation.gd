extends NavigationAgent2D
class_name NavigationNode

@export var body : CharacterBody2D = null

func _ready() -> void:
	if !body:
		print("Body is invalid: ", body)

func _physics_process(_delta: float) -> void:
	if is_navigation_finished():
		return
	else:
		process_navigation()

func process_navigation() -> void:
	if !is_navigation_finished():
		var navigation_point_direction = body.to_local(get_next_path_position()).normalized()
		body.velocity = navigation_point_direction * body.SPEED
		body.move_and_slide()

func set_path(new_target : Vector2) -> void:
	target_position = new_target
