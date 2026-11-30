
extends Control

@export var joystick_radius: float = 60.0

@onready var knob: Control = $JoystickKnob

var joystick_vector: Vector2 = Vector2.ZERO
var is_dragging: bool = false


func _ready() -> void:
	knob.position = (size - knob.size) / 2.0


func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed and get_global_rect().has_point(event.position):
			is_dragging = true
			update_joystick(event.position)
		elif not event.pressed and is_dragging:
			is_dragging = false
			reset_joystick()

	elif event is InputEventScreenDrag and is_dragging:
		update_joystick(event.position)

	elif event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed and get_global_rect().has_point(event.position):
				is_dragging = true
				update_joystick(event.position)
			elif not event.pressed and is_dragging:
				is_dragging = false
				reset_joystick()

	elif event is InputEventMouseMotion and is_dragging:
		update_joystick(event.position)


func update_joystick(touch_position: Vector2) -> void:
	var local_position = get_global_transform_with_canvas().affine_inverse() * touch_position
	var center = size / 2.0

	var direction = local_position - center
	direction = direction.limit_length(joystick_radius)

	joystick_vector = direction / joystick_radius
	var angle = atan2(joystick_vector.y, joystick_vector.x)
	
	GlobalState.send_controller_data({
	"type": "joystick",
	"angle": angle
	})
	
	knob.position = center + direction - knob.size / 2.0


func reset_joystick() -> void:
	joystick_vector = Vector2.ZERO

	GlobalState.send_controller_data({
		"type": "joystick",
		"angle": 0.0
	})

	knob.position = (size - knob.size) / 2.0
