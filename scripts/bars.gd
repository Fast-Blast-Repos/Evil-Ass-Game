
extends Control

const BARS = 40
const BAR_WIDTH = 8.0
const BAR_GAP = 4.0

const MIN_FREQ = 40.0
const MAX_FREQ = 16000.0

var analyzer: AudioEffectSpectrumAnalyzerInstance
var bars: Array[ColorRect] = []
var levels: Array[float] = []


func _ready() -> void:
	var bus_index = AudioServer.get_bus_index("Music")
	analyzer = AudioServer.get_bus_effect_instance(bus_index, 0)

	for i in range(BARS):
		var bar = ColorRect.new()
		bar.color = Color("c6f4ff99")
		bar.size = Vector2(BAR_WIDTH, 1)
		bar.mouse_filter = Control.MOUSE_FILTER_IGNORE

		add_child(bar)
		bars.append(bar)
		levels.append(0.0)


func _process(delta: float) -> void:
	if analyzer == null:
		return

	for i in range(BARS):
		var low = MIN_FREQ * pow(
			MAX_FREQ / MIN_FREQ,
			float(i) / BARS
		)
		
		var high = MIN_FREQ * pow(
			MAX_FREQ / MIN_FREQ,
			float(i + 1) / BARS
		)

		var magnitude = analyzer.get_magnitude_for_frequency_range(
			low,
			high,
			AudioEffectSpectrumAnalyzerInstance.MAGNITUDE_MAX
		).length()

		var db = linear_to_db(magnitude)
		var target = clampf((db + 60.0) / 55.0, 0.0, 1.0)

		levels[i] = lerpf(levels[i], target, 12.0 * delta)

		var bar_height = maxf(2.0, levels[i] * size.y)

		bars[i].size = Vector2(BAR_WIDTH, bar_height)
		bars[i].position = Vector2(
			i * (BAR_WIDTH + BAR_GAP),
			size.y - bar_height
		)
