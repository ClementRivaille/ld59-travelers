extends Node2D
class_name InstrumentsManager


@export var min_octave := 3
@export var melody_min := 4
@export var melody_max := 6
@export var melody_interval_sec := 8.0
@export var melody_interval_variance := 2.0
@export var strangers_interval := 2.0
@export var strangers_interval_variance := 0.5


@onready var player: SamplerInstrument = $PlayerInstrument
@onready var strangers: Array[StrangerInstrument] = [$Stranger1]
@onready var melody_timer: Timer = $melodyTimer

var notes: Array[String] = ["C", "D", "E", "F", "G", "A", "B"]
var history: Array[int] = []

func _ready() -> void:
	melody_timer.connect("timeout", playback_melody)

	# debug
	melody_timer.start()

func on_click(note: int, octave: int):
	var tone := notes[note]
	var played_octave := min_octave + octave
	history.append(NoteValue.get_note_value(tone, played_octave))
	if (history.size() > melody_max):
		history.remove_at(0)

	player.play_note(tone, played_octave)

func playback_melody():
	## Restart melody
	melody_timer.wait_time = melody_interval_sec + randf() * melody_interval_variance * 2 - melody_interval_variance
	melody_timer.start()

	var melody_size := randi_range(melody_min, melody_max)
	var melody: Array[int] = history.slice(-melody_size, history.size())

	var strangers_order : Array[StrangerInstrument] = strangers.duplicate()
	strangers_order.shuffle()

	for stranger in strangers_order:
		stranger.play_melody(melody)
		await get_tree().create_timer(strangers_interval + randf() * strangers_interval_variance * 2 - strangers_interval_variance).timeout
