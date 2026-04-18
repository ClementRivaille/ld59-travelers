extends Node2D
class_name ClickDetector

signal on_click(angle: int, distance: int)

var axis := Vector2.from_angle(PI/2 - 2*PI/7/2)

@export var distance_steps := 3

@onready var max_distance := get_viewport_rect().size.y / 2

func _input(event: InputEvent) -> void:
	if (event is InputEventMouse && event.is_pressed() && (event as InputEventMouse).button_mask == MouseButton.MOUSE_BUTTON_LEFT):
		var cursor_position := (event as InputEventMouse).position

		var angle := axis.angle_to(cursor_position - position)
		var angle_area := floori((angle + PI) / (2*PI/7))

		var distance := position.distance_to(cursor_position)
		var step := max_distance / distance_steps
		var distance_zone = mini(floori(distance / step), distance_steps -1)

		on_click.emit(angle_area, distance_zone)
