"""Refresh both Godot presets after adding scenes, scripts or weapon sprites.

Godot follows scene dependencies, but some are reached only by script path,
class name, or ResourceLoader.list_directory. JSON uses the preset include filter.
"""
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / "Src"
PRESETS = ROOT / "export_presets.cfg"


def export_roots():
    project = (ROOT / "project.godot").read_text(encoding="utf-8")
    paths = set(re.findall(r'="\*?res://([^"]+\.(?:tscn|tres|gd|png))"', project))
    for path in (ROOT / "Assets/Sprites/Mike/weapons").glob("*.png"):
        paths.add(path.relative_to(ROOT).as_posix())
    for script in SRC.rglob("*.gd"):
        code = script.read_text(encoding="utf-8")
        if re.search(r"^class_name ", code, re.MULTILINE):
            paths.add(script.relative_to(ROOT).as_posix())
        for ref in re.findall(r'"res://([^"]+)"', code):
            if not ref.endswith(("/", ".json")):
                paths.add(ref)
    # Bosses link to the next entrance or ending through an exported string.
    for scene in SRC.glob("Actors/*/*.tscn"):
        paths.update(re.findall(r'^next_scene = "res://([^"]+)"',
                                scene.read_text(encoding="utf-8"), re.MULTILINE))
    return sorted(paths)


if __name__ == "__main__":
    files = ", ".join(f'"res://{p}"' for p in export_roots())
    text = PRESETS.read_text(encoding="utf-8")
    updated = re.sub(r"^export_files=.*$", f"export_files=PackedStringArray({files})",
                     text, flags=re.MULTILINE)
    if updated != text:
        PRESETS.write_text(updated, encoding="utf-8")
