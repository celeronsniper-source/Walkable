extends Control

@onready var timer: Timer = $Timer
@onready var transition: ColorRect = $Transition

#sets the transition to false
func _ready() -> void:
	transition.modulate.a = 0
	transition.visible = false
	if transition.modulate.a <= 1.0:
		print("hi")

func _process(_delta: float) -> void:
	pass
#when the button is clicked it will do a certain functio
func _on_start_pressed() -> void:
	print("you have entered walkable")
	timer.start()
	
func _on_exit_pressed() -> void:
	print("Good bye")
	timer.start()
#make the transtition visible and makes it black
func _on_timer_timeout() -> void:
	transition.visible = true
	transition.modulate.a = snapped(transition.modulate.a + 0.1, 0.1)
	print(transition.modulate.a)
	
