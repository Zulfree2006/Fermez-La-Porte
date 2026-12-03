extends Area2D

signal player_entered(body: Node2D)
signal player_exited(body: Node2D)

@export var open_texture: Texture2D
@export var closed_texture: Texture2D

var is_open := false

@onready var animation: AnimatedSprite2D = $"AnimatedSprite2D"

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	animation.animation = "default"

func set_open(value: bool) -> void:
	is_open = value
	if value:
		animation.play("open")
		for body in get_overlapping_bodies():
			_on_body_entered(body)
	else:
		animation.play("close")

func _on_body_entered(body: Node2D) -> void:
	if is_open and body.is_in_group("player"):
		player_entered.emit(body)

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_exited.emit(body)
