extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

# The sprite that shows the frog. Kept null-safe so a level whose player has a
# differently named sprite can't crash.
@onready var _sprite: Sprite2D = get_node_or_null("Sprite2D") as Sprite2D


func _physics_process(delta: float) -> void:
	
	if not is_on_floor():
		velocity += get_gravity() * delta


	if Input.is_action_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY


	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
		# Face the way we're moving. The frog art already faces right, so we only
		# flip it when heading left.
		if _sprite:
			_sprite.flip_h = direction < 0
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
