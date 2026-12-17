extends CharacterBody2D


const SPEED = 110.0

var target = null
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	if target:
		_attack(delta)

func _attack(delta: float) -> void:
	var direction = (target.position - position).normalized()
	position += direction * SPEED * delta
	animated_sprite_2d.play("attack")

func _on_sight_body_entered(body: Node2D) -> void:
	if body.name == "player":
		target = body


func _on_sight_body_exited(body: Node2D) -> void:
	if body.name == "player":
		target = null
		animated_sprite_2d.play("idle")
