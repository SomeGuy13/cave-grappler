extends Node2D

@onready var sprite = $AnimatedSprite2D

var occupied = false
var enemy_child

func spawn_enemy(scene: String):
	occupied = true
	var enemy = load(scene)
	var enemy_instance = enemy.instantiate()
	enemy_instance.position = position
	enemy_child = enemy_instance
	sprite.visible = true
	sprite.play("opening")
	await sprite.animation_finished
	get_parent().add_child(enemy_instance)
	enemy = enemy_instance
	sprite.play("closing")
	await sprite.animation_finished
	sprite.visible = false
	print("occupied is: ", occupied)

func _process(delta):
	if enemy_child == null:
		occupied = false
