extends Node

var finger := -1
var origin := Vector2.ZERO
var intent := Vector2.ZERO

func cancel() -> void:
	finger = -1
	intent = Vector2.ZERO

func _ready() -> void:
	get_viewport().size_changed.connect(cancel)
	get_window().focus_exited.connect(cancel)

func _notification(what: int) -> void:
	if what in [NOTIFICATION_APPLICATION_PAUSED, NOTIFICATION_APPLICATION_FOCUS_OUT]:
		cancel()

func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch and event.index == finger:
		if event.canceled or not event.pressed:
			cancel()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch and event.pressed and not event.canceled and finger == -1:
		finger = event.index
		origin = event.position
	elif event is InputEventScreenDrag and event.index == finger:
		var offset: Vector2 = event.position - origin
		var size := get_viewport().get_visible_rect().size
		var distance := offset.length() / minf(size.x, size.y)
		intent = offset.normalized() * clampf((distance - 0.012) / 0.085, 0.0, 1.0)
