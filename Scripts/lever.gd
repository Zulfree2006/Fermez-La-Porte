extends Area2D

signal toggled(is_on: bool)

@export var openLever: Texture2D
@export var closedLever: Texture2D

var is_on := false
var player_in_range := false

@onready var sprite: Sprite2D = $Sprite2D

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	sprite.texture = closedLever

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_in_range = true

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_in_range = false

func _unhandled_input(event: InputEvent) -> void:
	if player_in_range and event.is_action_pressed("interact"):
		is_on = not is_on
		sprite.texture = openLever if is_on else closedLever
		toggled.emit(is_on)
