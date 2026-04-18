extends Node2D
class_name InstrumentsManager

@onready var player: SamplerInstrument = $PlayerInstrument

var notes: Array[String] = ["C", "D", "E", "F", "G", "A", "B"]

@export var min_octave := 3

func on_click(note: int, octave: int):
	player.play_note(notes[note], min_octave + octave)
