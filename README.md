# Save Slot Lite — Godot 4

Free Godot 4 addon for managing save slots — up to 3 slots, JSON file storage.

## Features (Lite — Free)

- `save(slot, data)` — write a Dictionary to a slot
- `load_slot(slot)` — read back the Dictionary
- `delete_slot(slot)` — remove a save file
- `has_save(slot)` — check if slot has data
- `used_slots()` — list of occupied slot indices
- `slot_count()` — total number of slots
- JSON storage in `user://saves/`
- Signals: `slot_saved(slot)`, `slot_loaded(slot)`, `slot_deleted(slot)`

## Quick Start

```gdscript
# Autoload: SaveSlot
SaveSlot.save(0, {"player": "hero", "level": 5, "hp": 100})
var data = SaveSlot.load_slot(0)
print(data["player"])  # hero
```

## Upgrade to PRO

[Save Slot PRO](https://godot-forge.itch.io/save-slot-pro-godot) adds:
- Unlimited save slots (`set_max_slots(n)`)
- **Metadata per slot** — version, label, timestamp
- **Autosave** with configurable interval and data callback
- `copy_slot(from, to)` — duplicate saves
- `next_free_slot()` / `free_slots()`
- `get_metadata(slot)` / `get_save_version(slot)`
- Save versioning via `set_version(n)`

---
Made with ♥ by [GodotForge](https://itch.io/profile/godot-forge)
