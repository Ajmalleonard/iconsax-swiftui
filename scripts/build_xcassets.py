#!/usr/bin/env python3
"""
build_xcassets.py
-----------------
Generates a SwiftUI-compatible Media.xcassets catalog from the Iconsax SVG source files.

Structure expected at script root:
  assets/icons/<variant>/<iconname>.svg

Output:
  Sources/IconsaxSwiftUI/Resources/Media.xcassets/

Each icon+variant becomes an imageset named:
  <iconname>_<variant>.imageset/

Usage:
  python3 scripts/build_xcassets.py

Run from the package root (Iconsax-swiftui/).
"""

import os
import json
import shutil
import sys

# ---------------------------------------------------------------------------
# Configuration
# ---------------------------------------------------------------------------

SCRIPT_DIR    = os.path.dirname(os.path.abspath(__file__))
PACKAGE_ROOT  = os.path.dirname(SCRIPT_DIR)

SOURCE_ROOT   = os.path.join(PACKAGE_ROOT, "assets", "icons")
XCASSETS_PATH = os.path.join(
    PACKAGE_ROOT, "Sources", "IconsaxSwiftUI", "Resources", "Media.xcassets"
)

VARIANTS = ["bold", "broken", "bulk", "linear", "outline", "twotone"]

# Contents.json for the root of the .xcassets catalog
XCASSETS_ROOT_CONTENTS = {
    "info": {
        "author": "xcode",
        "version": 1
    }
}

# Contents.json template for each imageset
def imageset_contents(svg_filename: str) -> dict:
    return {
        "images": [
            {
                "filename": svg_filename,
                "idiom": "universal"
            }
        ],
        "info": {
            "author": "xcode",
            "version": 1
        },
        "properties": {
            # Tells Xcode to treat this as a vector and render at any scale
            "preserves-vector-representation": True,
            "template-rendering-intent": "template"
        }
    }

# ---------------------------------------------------------------------------
# Helpers
# ---------------------------------------------------------------------------

def write_json(path: str, data: dict) -> None:
    with open(path, "w", encoding="utf-8") as f:
        json.dump(data, f, indent=2)
        f.write("\n")


def sanitize_icon_name(filename: str) -> str:
    """Strip the .svg extension and lowercase the name."""
    return os.path.splitext(filename)[0].lower()


# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------

def build_xcassets() -> None:
    print(f"Package root:  {PACKAGE_ROOT}")
    print(f"Source icons:  {SOURCE_ROOT}")
    print(f"Output path:   {XCASSETS_PATH}")
    print()

    # Validate source directory
    if not os.path.isdir(SOURCE_ROOT):
        print(f"ERROR: Source directory not found: {SOURCE_ROOT}", file=sys.stderr)
        sys.exit(1)

    # Create xcassets root if it doesn't exist
    os.makedirs(XCASSETS_PATH, exist_ok=True)

    # Write root Contents.json
    write_json(os.path.join(XCASSETS_PATH, "Contents.json"), XCASSETS_ROOT_CONTENTS)

    total = 0
    skipped = 0
    errors = []

    for variant in VARIANTS:
        variant_dir = os.path.join(SOURCE_ROOT, variant)

        if not os.path.isdir(variant_dir):
            print(f"  [WARN] Variant folder not found, skipping: {variant_dir}")
            continue

        target_names = [a.lower() for a in sys.argv[1:]] if len(sys.argv) > 1 else None

        svg_files = sorted(
            f for f in os.listdir(variant_dir)
            if f.lower().endswith(".svg") and not f.startswith(".")
            and (not target_names or sanitize_icon_name(f) in target_names)
        )

        print(f"Processing '{variant}': {len(svg_files)} icons")

        for svg_file in svg_files:
            icon_name = sanitize_icon_name(svg_file)
            asset_name = f"{icon_name}_{variant}"
            imageset_dir = os.path.join(XCASSETS_PATH, f"{asset_name}.imageset")

            try:
                os.makedirs(imageset_dir, exist_ok=True)

                # Copy the SVG into the imageset folder
                src = os.path.join(variant_dir, svg_file)
                dst = os.path.join(imageset_dir, svg_file)
                shutil.copy2(src, dst)

                # Write Contents.json
                contents = imageset_contents(svg_file)
                write_json(os.path.join(imageset_dir, "Contents.json"), contents)

                total += 1

            except Exception as e:
                errors.append(f"{asset_name}: {e}")
                skipped += 1

    print()
    print(f"Done! Created {total} imagesets.", end="")
    if skipped:
        print(f"  ({skipped} skipped due to errors)")
    else:
        print()

    if errors:
        print("\nErrors:")
        for err in errors:
            print(f"  - {err}")
        sys.exit(1)


if __name__ == "__main__":
    build_xcassets()
