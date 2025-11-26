extends Area3D

enum PowerUpType { SPEED, SHIELD }

@export var powerup_type: PowerUpType = PowerUpType.SPEED

var rotation_speed = 3.0
var float_amplitude = 0.3
var float_speed = 3.0
var time = 0.0
var initial_y = 1.5


func _ready():
	position.y = initial_y
	body_entered.connect(_on_body_entered)
	


func _process(delta):
	time += delta
	rotate_y(rotation_speed * delta)
	position.y = initial_y + sin(time * float_speed) * float_amplitude


func _on_body_entered(body):
	if body.name == "Player":
		if powerup_type == PowerUpType.SPEED:
			body.activate_speed_boost()
			print("⚡ Power-Up de Velocidad recogido")
		else:
			body.activate_shield()
			print("🛡️ Power-Up de Escudo recogido")
		queue_free()
