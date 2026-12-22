@tool
extends Control

var is_targeting := false:
	set(value):
		is_targeting = value
		queue_redraw()


func _draw() -> void:
	var color := Color.YELLOW if is_targeting else Color.RED

	draw_circle(Vector2.ZERO, 4.0, Color.DIM_GRAY)
	draw_circle(Vector2.ZERO, 3.0, Color.WHITE)

	for direction in [Vector2.RIGHT, Vector2.LEFT, Vector2.DOWN, Vector2.UP]:
		draw_line(direction * 8.0, direction * 14.0, color, 3.0)
