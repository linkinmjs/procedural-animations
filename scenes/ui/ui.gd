extends Control

@onready var pomodoro_btn: Button = $VBoxContainer/HBoxContainer/Pomodoro
@onready var short_break_btn: Button = $VBoxContainer/HBoxContainer/ShortBreak
@onready var long_break_btn: Button = $VBoxContainer/HBoxContainer/LongBreak
@onready var start_btn: Button = $VBoxContainer/HBoxContainer3/Start
@onready var pause_btn: Button = $VBoxContainer/HBoxContainer3/Pause
@onready var time_remaing_label: Label = $VBoxContainer/HBoxContainer2/TimeRemaingLabel
@onready var time_remaing_timer: Timer = $VBoxContainer/HBoxContainer2/TimeRemaingTimer

func _ready() -> void:
	pomodoro_btn.pressed.connect(_on_pomodoro_btn_pressed)
	short_break_btn.pressed.connect(_on_short_break_btn_pressed)
	long_break_btn.pressed.connect(_on_long_break_btn_pressed)
	start_btn.pressed.connect(_on_start_btn_pressed)
	pause_btn.pressed.connect(_on_pause_btn_pressed)
	_on_pomodoro_btn_pressed()

func _process(_delta: float) -> void:
	if time_remaing_timer.is_stopped():
		return
	_update_time_remaing_label(int(time_remaing_timer.time_left))

func _on_pomodoro_btn_pressed() -> void:
	time_remaing_timer.stop()
	time_remaing_timer.set_wait_time(GameManager.pomodoro_time_duration)
	_update_time_remaing_label(GameManager.pomodoro_time_duration)
	
func _on_short_break_btn_pressed() -> void:
	time_remaing_timer.stop()
	time_remaing_timer.set_wait_time(GameManager.short_break_time_duration)
	_update_time_remaing_label(GameManager.short_break_time_duration)
	
func _on_long_break_btn_pressed() -> void:
	time_remaing_timer.stop()
	time_remaing_timer.set_wait_time(GameManager.long_break_time_duration)
	_update_time_remaing_label(GameManager.long_break_time_duration)
	
func _on_start_btn_pressed() -> void:
	time_remaing_timer.set_paused(true)
	_update_pause_btn_text()
	time_remaing_timer.start()
	
func _on_pause_btn_pressed() -> void:
	_update_pause_btn_text()

func _update_time_remaing_label(seconds: int) -> void:
	var m := seconds / 60
	var s := seconds % 60
	time_remaing_label.text = "%02d:%02d" % [m, s]

func _update_pause_btn_text() -> void:
	if time_remaing_timer.is_paused():
		time_remaing_timer.set_paused(false)
		pause_btn.text = "pause"
	else:
		time_remaing_timer.set_paused(true)
		pause_btn.text = "continue"
