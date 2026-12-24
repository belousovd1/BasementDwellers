# BasementDwellers
Personal Game for Friends

## Exporting with Godot 4.7

The Windows and Web presets package selected resources and their dependencies.
After adding or moving scenes, scripts, or Mike's weapon sprites, run
`python scripts/sync_exports.py` from the project root before exporting.
Commit the updated `export_presets.cfg` with the asset changes.
The presets include dialogue JSON automatically. If you add a directory
loaded dynamically at runtime, include it in `export_roots()` too.
