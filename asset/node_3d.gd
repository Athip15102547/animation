extends Node3D

@onready var lighting_system = $LightingSystem

func _ready() -> void:
	$Run/AnimationPlayer.play("mixamo_com")
	$CrouchedWalking/AnimationPlayer.play("mixamo_com")
	$FallingForwardDeath/AnimationPlayer.play("mixamo_com")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# Handle lighting preset switching
	if Input.is_action_just_pressed("ui_accept"):  # Enter key
		lighting_system.set_dramatic_preset()
		print("Switched to Dramatic Lighting")
	elif Input.is_action_just_pressed("ui_cancel"):  # Escape key
		lighting_system.set_soft_preset()
		print("Switched to Soft Lighting")
	elif Input.is_action_just_pressed("ui_select"):  # Space key
		lighting_system.set_cinematic_preset()
		print("Switched to Cinematic Lighting")

func _input(event):
	if event is InputEventKey and event.pressed:
		match event.keycode:
			KEY_1:
				lighting_system.set_dramatic_preset()
				print("Dramatic Lighting Preset")
			KEY_2:
				lighting_system.set_soft_preset()
				print("Soft Lighting Preset")
			KEY_3:
				lighting_system.set_cinematic_preset()
				print("Cinematic Lighting Preset")
