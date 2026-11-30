extends HitTarget

@onready var flame = $VfxFlame

var breakable_explosive_barrel = preload("res://entities/props/ExplosiveBarrelBreakable.tscn")
var hp: int = 5

func _take_damage(damage: int):
	hp -= damage
	
	if hp > 0 and $Timer.is_stopped():
		$Timer.start()
		flame.start()
	
	if hp < 1:
		VfxManager.spawn_explosion(global_position)
		var bk = breakable_explosive_barrel.instantiate()
		get_parent().add_child(bk)
		bk.global_transform = global_transform
		queue_free()

func on_shot(position: Vector3, normal: Vector3, damage: int):
	VfxManager.spawn_sparks(position, normal)
	_take_damage(damage)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	_take_damage(1)
