class_name CelestialBody
extends Node2D

@export_category("gravity")
@export_range(0.0, 1_000_000.0) var mass: float = 1.0
@export var velocity: Vector2 = Vector2.ZERO

func _physics_process(delta: float) -> void:
	position += velocity * delta
