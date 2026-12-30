extends Label

var time_elapsed: float = 0.0
var running: bool = true

func _process(delta: float) -> void:
	if running:
		time_elapsed += delta
		text = format_time(time_elapsed)

func format_time(seconds: float) -> String:
	var mins = int(seconds) / 60
	var secs = int(seconds) % 60
	var msec = int((seconds - int(seconds)) * 100)
	return "%02d:%02d.%02d" % [mins, secs, msec]

func stop_stopwatch() -> void:
	running = false

func reset_stopwatch() -> void:
	time_elapsed = 0.0
