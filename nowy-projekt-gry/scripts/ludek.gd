extends CharacterBody2D
@onready var animated_sprite2d = $AnimatedSprite2D
@onready var jumpsound: AudioStreamPlayer2D = $jumpsound

const SPEED = 300.0
const JUMP_VELOCITY = -850.0
func _ready():
	add_to_group("player")

func _physics_process(delta: float) -> void:
	# animacja
	if velocity.x > 1 or velocity.x<-1:
		animated_sprite2d.animation = "run"
	else:
		animated_sprite2d.animation = "idle"
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		animated_sprite2d.animation = "jump"
		
	# Handle jump.
	if Input.is_action_just_pressed("skok") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jumpsound.play()
	# Get the input direction and handle the movement/deceleration.
	var direction := Input.get_axis("lewo", "prawo")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	
	if direction == 1.0:
		animated_sprite2d.flip_h = false
	elif direction == -1.0 :
		animated_sprite2d.flip_h = true
func _input(event):
	if event.is_action_pressed("zapisz"):
		SaveLoad.save_game()
