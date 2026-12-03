extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	get_tree().paused = false

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		if get_tree().paused:
			visible = false
			get_tree().paused = false
		else:
			visible = true
			get_tree().paused = true

func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_resume_pressed() -> void:
	visible = false
	get_tree().paused = false


func _on_save_pressed() -> void:
	SaveLoad._save()



func _on_load_pressed() -> void:
	SaveLoad._load()
	visible = false
	get_tree().paused = false
