extends Control

@onready var prev_work_area = $Screen/ColorRect/AllComponentsContainer/DisplayContainer/MarginContainer/VBoxContainer/PrevWorkArea
@onready var work_area = $Screen/ColorRect/AllComponentsContainer/DisplayContainer/MarginContainer/VBoxContainer/WorkArea
@onready var all_buttons = $Screen/ColorRect/AllComponentsContainer/AllButtons

var has_been_used := false
var first_number : float
var second_number : float
var operator := ""
var decimal_allowed := true

func _ready():
	for buttons in all_buttons.get_children():
		for btn in buttons.get_children():
			if btn.name.is_valid_int():
				btn.pressed.connect(Callable(self, "_number_buttons").bind(btn))
				
				
func _number_buttons(btn):
	if not has_been_used:
		work_area.text = btn.name
		has_been_used = true
		decimal_allowed = true
	else:
		work_area.text += btn.name


func _on_equal_btn_pressed():
	if operator == "":
		return

	var a := first_number
	var b : float

	# Capture a new b only if the user typed since the last op
	if has_been_used:
		second_number = work_area.text.to_float()
		b = second_number
	else:
		b = second_number

	# Compute
	var result : float
	match operator:
		"+":
			result = a + b
		"-":
			result = a - b
		"*":
			result = a * b
		"/":
			if b == 0.0:
				work_area.text = "Error"
				prev_work_area.text = str(a) + " / 0 ="
				has_been_used = false
				decimal_allowed = true
				return
			result = a / b
		_:
			result = b

	# Update displays
	prev_work_area.text = str(a) + " " + operator + " " + str(b) + " ="
	work_area.text = str(snappedf(result, 0.0000000001))

	# Prepare for repeat "="
	first_number = result
	has_been_used = false
	decimal_allowed = true


func _on_addition_btn_pressed():
	has_been_used = false
	first_number = work_area.text.to_float()
	operator = "+"
	prev_work_area.text = str(first_number) + " " + operator
	decimal_allowed = true


func _on_subtraction_btn_pressed():
	has_been_used = false
	first_number = work_area.text.to_float()
	operator = "-"
	prev_work_area.text = str(first_number) + " " + operator
	decimal_allowed = true


func _on_multiplication_btn_pressed():
	has_been_used = false
	first_number = work_area.text.to_float()
	operator = "*"
	prev_work_area.text = str(first_number) + " " + operator
	decimal_allowed = true


func _on_division_btn_pressed():
	has_been_used = false
	first_number = work_area.text.to_float()
	operator = "/"
	prev_work_area.text = str(first_number) + " " + operator
	decimal_allowed = true


func _on_delete_btn_pressed():
	if has_been_used:
		if work_area.text.length() >= 2:
			work_area.text = work_area.text.left(-1)
		else:
			decimal_allowed = true
			work_area.text = "0"
			has_been_used = false


func _on_negate_btn_pressed():
	var result : float
	first_number = work_area.text.to_float()
	result = -first_number
	if not has_been_used:
		prev_work_area.text = "-" + str(first_number)
	else:
		prev_work_area.text = str(first_number)
	
	work_area.text = str(result)
	has_been_used = true


func _on_clear_btn_pressed():
	has_been_used = false
	prev_work_area.text = ""
	work_area.text = "0"
	decimal_allowed = true


func _on_decimal_btn_pressed():
	if decimal_allowed:
		if has_been_used == true:
			work_area.text = work_area.text + "."
			decimal_allowed = false
		else:
			work_area.text = "0."
			has_been_used = true
			decimal_allowed = false
