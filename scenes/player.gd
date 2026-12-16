extends CharacterBody2D


const SPEED = 150.0
# Pythagorean theorem used to compute x and y components of 45 degree
# diagonal moving at SPEED
# Assuming abs(x component) == abs(y component), which is true if moving at 45 degree diagonal,
# and A^2 + B^2 = C^2, then A = B so A^2 + A^2 = C^2 so 
# C^2 = 2A^2 so C^2 / 2 = A^2 so sqrt(C^2 / 2) = A
const DEGREE_45_DIAGONAL_SPEED_COMPONENT = sqrt(SPEED*SPEED/2)
var facing: String = "east"


func _physics_process(delta: float) -> void:
	# Add the gravity.
	#if not is_on_floor():
		#velocity += get_gravity() * delta

	# Require full animation to play before accepting
	# any other input
	if %AnimatedSprite2D.animation.contains("trifactor") && \
	%AnimatedSprite2D.is_playing():
		return


	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var horizontal_direction := ceilf(Input.get_axis("left", "right"))
	var vertical_direction := ceilf(Input.get_axis("up", "down"))
	if horizontal_direction:
		velocity.x = horizontal_direction * SPEED
		if velocity.x > 0:
			%AnimatedSprite2D.play("walk_east")
			facing = "east"
		elif velocity.x < 0:
			%AnimatedSprite2D.play("walk_west")
			facing = "west"
	else:
		
		if velocity.x > 0:
			%AnimatedSprite2D.play("east")
			facing = "east"
		elif velocity.x < 0:
			%AnimatedSprite2D.play("west")
			facing = "west"
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
		
		
	if vertical_direction:
		velocity.y = vertical_direction * SPEED
		if velocity.y > 0:
			%AnimatedSprite2D.play("walk_south")
			facing = "south"
		elif velocity.y < 0:
			%AnimatedSprite2D.play("walk_north")
			facing = "north"
	else:
		if velocity.y > 0:
			%AnimatedSprite2D.play("south")
			facing = "south"
		elif velocity.y < 0:
			%AnimatedSprite2D.play("north")
			facing = "north"
		velocity.y = move_toward(velocity.y, 0, SPEED)
		
	# moving diagonally
	if vertical_direction && horizontal_direction:
		velocity.y = vertical_direction * DEGREE_45_DIAGONAL_SPEED_COMPONENT
		velocity.x = horizontal_direction * DEGREE_45_DIAGONAL_SPEED_COMPONENT
		
	if Input.is_action_just_pressed("primary_interact"):
		if facing == "north":
			%AnimatedSprite2D.play("trifactor_north")
		elif facing == "south":
			%AnimatedSprite2D.play("trifactor_south")
		elif facing == "east":
			%AnimatedSprite2D.play("trifactor_east")
		elif facing == "west":
			%AnimatedSprite2D.play("trifactor_west")
			

	move_and_slide()

# After interaction animation, go to idle animation facing that direction
func _on_animated_sprite_2d_animation_finished() -> void:
	if %AnimatedSprite2D.animation.contains("north"):
		%AnimatedSprite2D.play("north")
	elif %AnimatedSprite2D.animation.contains("south"):
		%AnimatedSprite2D.play("south")
	elif %AnimatedSprite2D.animation.contains("west"):
		%AnimatedSprite2D.play("west")
	elif %AnimatedSprite2D.animation.contains("east"):
		%AnimatedSprite2D.play("east")
		
