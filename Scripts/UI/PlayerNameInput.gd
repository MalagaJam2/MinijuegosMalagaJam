extends LineEdit

func _ready():
	focus_mode = Control.FOCUS_ALL
	mouse_filter = Control.MOUSE_FILTER_STOP

func _gui_input(event):
	if event is InputEventMouseButton:
		print("LineEdit ha recibido un clic")

func _focus_entered():
	print("LineEdit ha recibido el foco")
