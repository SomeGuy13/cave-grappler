extends Node2D

@export var move_speed = 100
@export var health = 1

@onready var sprite = $AnimatedSprite2D
@onready var hitbox = $HitBox

var move_direction = 1

func _ready() -> void:
	sprite.play("default")

func _process(delta: float) -> void:
	position.x += move_speed * move_direction * delta

func take_damage(damage):
	health -= damage
	
	if health <= 0:
		die()

func die():
	position.y += 5
	move_speed = 0
	hitbox.process_mode = Node.PROCESS_MODE_DISABLED
	sprite.stop()
	sprite.play("die")
	await sprite.animation_finished
	queue_free()

func _on_wall_detector_entered(body: Node2D) -> void:
	move_direction *= -1
	scale.x *= -1

func _on_floor_detector_exited(body: Node2D) -> void:
	move_direction *= -1
	scale.x *= -1

func apply_knockback(position, knockback_strength):
	pass
