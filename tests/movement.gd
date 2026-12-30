extends SceneTree

var failed := false

func check(ok: bool, label: String) -> void:
	if not ok:
		failed = true
		push_error(label)

func _initialize() -> void:
	run.call_deferred()

func touch(pos: Vector2, pressed: bool, canceled := false) -> void:
	var e := InputEventScreenTouch.new()
	e.position = pos
	e.pressed = pressed
	e.canceled = canceled
	root.push_input(e, true)

func drag(pos: Vector2) -> void:
	var e := InputEventScreenDrag.new()
	e.position = pos
	root.push_input(e, true)

func run() -> void:
	change_scene_to_file(ProjectSettings.get_setting("application/run/main_scene"))
	await scene_changed
	var host := current_scene.get_node("RunHost")
	var router := host.get_node("InputRouter")
	for size in [Vector2i(720,1280),Vector2i(1280,720)]:
		var before: Vector3 = host.player.position
		root.size = size
		await process_frame
		check(router.finger == -1 and host.player.position.distance_to(before)<0.15,"rotation")
		for fraction in [Vector2(.2,.2),Vector2(.8,.2),Vector2(.2,.8),Vector2(.8,.8)]:
			var start: Vector2 = root.get_visible_rect().size * fraction
			touch(start,true)
			drag(start+Vector2.ONE)
			check(router.intent == Vector2.ZERO,"dead zone")
			before = host.player.position
			drag(start+Vector2(130,-130))
			for tick in 6:
				await physics_frame
			check(host.player.position.x > before.x and host.player.position.z < before.z and host.player.is_on_floor(),"movement")
			touch(start,false,fraction.x < .5)
			check(router.intent == Vector2.ZERO,"stop")
		touch(Vector2.ONE,true)
		drag(Vector2(140,140))
		root.focus_exited.emit()
		check(router.finger == -1,"focus")
		touch(Vector2.ONE,true)
		drag(Vector2(140,140))
	print("Movement checks ", "FAILED" if failed else "passed")
	quit(1 if failed else 0)
