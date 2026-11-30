extends Node3D

@export var emitting: bool = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$GPUParticles3D.emitting = emitting

func start():
	$GPUParticles3D.emitting = true

func stop():
	$GPUParticles3D.emitting = false
