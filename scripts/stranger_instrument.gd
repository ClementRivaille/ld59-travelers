extends Node2D
class_name StrangerInstrument

@onready var sampler: SamplerInstrument = $SamplerInstrument

@export var note_time := 1.0
@export var variance := 0.1

var busy := false

func play_melody(melody: Array[int]) -> void:
	if busy: return

	busy = true
	var time := note_time + randf() * variance * 2 - variance

	for note in melody:
		sampler.play_note(NoteValue.get_note_name(note), NoteValue.get_note_octave(note))
		await get_tree().create_timer(time).timeout
		sampler.release()

	busy = false
