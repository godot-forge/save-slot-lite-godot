extends Node

const MAX_SLOTS := 3
const SAVE_DIR := "user://saves/"

signal slot_saved(slot: int)
signal slot_loaded(slot: int)
signal slot_deleted(slot: int)

func _ready() -> void:
	DirAccess.make_dir_recursive_absolute(SAVE_DIR)

func _path(slot: int) -> String:
	return SAVE_DIR + "slot_%d.json" % slot

func save(slot: int, data: Dictionary) -> bool:
	if slot < 0 or slot >= MAX_SLOTS:
		return false
	var f := FileAccess.open(_path(slot), FileAccess.WRITE)
	if f == null:
		return false
	f.store_string(JSON.stringify(data))
	f.close()
	emit_signal("slot_saved", slot)
	return true

func load_slot(slot: int) -> Dictionary:
	if slot < 0 or slot >= MAX_SLOTS:
		return {}
	if not FileAccess.file_exists(_path(slot)):
		return {}
	var f := FileAccess.open(_path(slot), FileAccess.READ)
	if f == null:
		return {}
	var text: String = f.get_as_text()
	f.close()
	var result = JSON.parse_string(text)
	if result == null or not result is Dictionary:
		return {}
	emit_signal("slot_loaded", slot)
	return result

func delete_slot(slot: int) -> bool:
	if slot < 0 or slot >= MAX_SLOTS:
		return false
	if not FileAccess.file_exists(_path(slot)):
		return false
	DirAccess.remove_absolute(_path(slot))
	emit_signal("slot_deleted", slot)
	return true

func has_save(slot: int) -> bool:
	return FileAccess.file_exists(_path(slot))

func slot_count() -> int:
	return MAX_SLOTS

func used_slots() -> Array:
	var result: Array = []
	for i in range(MAX_SLOTS):
		if has_save(i):
			result.append(i)
	return result
