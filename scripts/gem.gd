extends AnimatedSprite2D

@export var bob_timer_initial = 1
var bob_timer
var move_direction = 1

signal player_won

func _ready() -> void:
	bob_timer = bob_timer_initial
	play("sparkle")

func _process(delta: float) -> void:
	bob_timer -= delta
	
	if bob_timer <= 0:
		move_direction *= -1
		position.y -= 5 * move_direction
		bob_timer = bob_timer_initial

func _on_area_entered(area: Area2D) -> void:
	player_won.emit()
