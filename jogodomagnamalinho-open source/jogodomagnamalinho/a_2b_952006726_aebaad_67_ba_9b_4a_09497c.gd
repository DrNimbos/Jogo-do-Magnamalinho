extends Node2D

@onready var button: Button = $Button
@onready var line_edit: LineEdit = $LineEdit
@onready var label: Label = $Label
@onready var label_2: Label = $Label2
@onready var label_3: Label = $Label3
@onready var label_4: Label = $Label4


var di_ini = 0;
var di_atual = 0;


func _ready():
	$AudioStreamPlayer.play()
	label.text = "DINHEIRO ATUAL: " + str(di_atual)
	label_2.text = "DINHEIRO dinheiro colocado porra-: " + str(di_ini)

func _on_button_pressed() -> void:
	var moeda_fodase = randi() % 2
	if moeda_fodase < 1:
		di_atual -= di_ini * 3
		label_3.add_theme_color_override("font_color", Color(1.0, 0.0, 0.0, 1.0))
		label_2.add_theme_color_override("font_color", Color(1.0, 0.0, 0.0, 1.0))
		label_3.text = "PERDEU"
		$AudioStreamPlayer2.play()
	else:
		di_atual += di_ini * 2
		label_2.add_theme_color_override("font_color", Color(0.0, 1.0, 0.188, 1.0))
		label_3.add_theme_color_override("font_color", Color(0.0, 1.0, 0.188, 1.0))
		label_3.text = "GANHO"
		$AudioStreamPlayer3.play()
	label.text = "DINHEIRO ATUAL: " + str(di_atual)


func _on_line_edit_text_submitted(new_text: String) -> void:
	di_ini = float(new_text)
	label_2.text = "DINHEIRO dinheiro colocado porra-: " + str(di_ini)
