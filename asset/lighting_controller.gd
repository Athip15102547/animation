extends Node3D

@onready var main_light = $MainDirectionalLight
@onready var rim_light = $RimLight
@onready var key_light = $KeyLight
@onready var fill_light = $FillLight
@onready var warm_accent = $AccentLights/WarmAccent
@onready var cool_accent = $AccentLights/CoolAccent
@onready var purple_accent = $AccentLights/PurpleAccent

var time_passed: float = 0.0
var base_warm_color = Color(1.2, 0.6, 0.4, 1)
var base_cool_color = Color(0.4, 0.8, 1.2, 1)
var base_purple_color = Color(0.8, 0.4, 1.2, 1)

func _ready():
	# Start with a subtle animation
	create_tween_cycle()

func _process(delta):
	time_passed += delta
	
	# Animate accent lights with subtle color variations
	animate_accent_lights()
	
	# Subtle directional light rotation for moving shadows
	animate_main_light()

func animate_accent_lights():
	# Warm accent light pulsing
	var warm_intensity = 1.8 + sin(time_passed * 2.0) * 0.3
	warm_accent.light_energy = warm_intensity
	
	# Cool accent light with color shifting
	var cool_hue_shift = sin(time_passed * 1.5) * 0.1
	cool_accent.light_color = Color(
		base_cool_color.r + cool_hue_shift,
		base_cool_color.g,
		base_cool_color.b - cool_hue_shift,
		1.0
	)
	
	# Purple accent with gentle breathing effect
	var purple_intensity = 1.2 + sin(time_passed * 0.8) * 0.2
	purple_accent.light_energy = purple_intensity
	
	# Subtle color temperature shift for purple
	var purple_temp_shift = sin(time_passed * 1.2) * 0.1
	purple_accent.light_color = Color(
		base_purple_color.r + purple_temp_shift,
		base_purple_color.g,
		base_purple_color.b,
		1.0
	)

func animate_main_light():
	# Very subtle rotation of main directional light for moving shadows
	var rotation_offset = sin(time_passed * 0.5) * 0.1
	main_light.rotation_degrees.y = rotation_offset * 10
	
	# Subtle intensity variation
	var intensity_variation = 1.2 + sin(time_passed * 0.3) * 0.1
	main_light.light_energy = intensity_variation

func create_tween_cycle():
	# Create a beautiful color cycling effect for rim light
	var tween = create_tween()
	tween.set_loops()
	
	# Cycle through beautiful colors
	var colors = [
		Color(0.8, 0.9, 1.2, 1),    # Cool blue
		Color(1.0, 0.8, 1.2, 1),    # Warm magenta
		Color(0.6, 1.0, 0.8, 1),    # Cool green
		Color(1.2, 0.9, 0.6, 1)     # Warm yellow
	]
	
	for color in colors:
		tween.tween_property(rim_light, "light_color", color, 3.0)
		tween.tween_interval(1.0)

# Function to create dramatic lighting preset
func set_dramatic_preset():
	main_light.light_energy = 1.5
	key_light.light_energy = 3.0
	fill_light.light_energy = 0.8
	warm_accent.light_energy = 2.2
	cool_accent.light_energy = 1.8
	purple_accent.light_energy = 1.5

# Function to create soft lighting preset
func set_soft_preset():
	main_light.light_energy = 0.8
	key_light.light_energy = 1.5
	fill_light.light_energy = 1.2
	warm_accent.light_energy = 1.0
	cool_accent.light_energy = 1.0
	purple_accent.light_energy = 0.8

# Function to create cinematic lighting preset
func set_cinematic_preset():
	main_light.light_energy = 1.0
	key_light.light_energy = 2.8
	fill_light.light_energy = 0.5
	warm_accent.light_energy = 2.5
	cool_accent.light_energy = 0.3
	purple_accent.light_energy = 1.8
