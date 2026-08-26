extends Node2D

@onready var star: CelestialBody = $Star
@onready var asteroid: CelestialBody = $Asteroid

@export_range(1.0, 100.0) var gravity:float = 1.0

func _ready() -> void:
	pass # Replace with function body.


func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	star.velocity += force_due_to_gravity(star, asteroid)
	asteroid.velocity += force_due_to_gravity(asteroid, star)

func force_due_to_gravity(body1:CelestialBody, body2:CelestialBody) -> Vector2:
	var displacement = (body2.position - body1.position).normalized()
	var r2 = body1.position.distance_squared_to(body2.position)
	return displacement * gravity * body2.mass / r2
