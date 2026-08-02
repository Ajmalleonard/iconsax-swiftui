# IconsaxSwiftUI

> **A huge, heartfelt thank you & shoutout to [Vusax](https://vusax.com) and the creators of the original [Iconsax](https://iconsax.io) library!** ❤️‍🔥
> 
> We love Iconsax so much that we built this native SwiftUI wrapper just for fun to empower iOS & Apple platform developers to use all 5,400+ icons effortlessly in their apps!
> 
> Check out the original creators & library:
> - **Website:** [iconsax.io](https://iconsax.io)
> - **Vusax:** [vusax.com](https://vusax.com)

---

A production-ready SwiftUI package that wraps the [Iconsax](https://iconsax.io) icon library (~900 icons across 6 variants, 5,400+ total assets) as a first-class SwiftUI component.

Icons scale automatically with `.font()`, respond to `.foregroundColor()` and `.tint()`, and support both global and per-icon variant control — just like SF Symbols.

---

## Features

- **900+ icons** across 6 visual variants: `bold`, `broken`, `bulk`, `linear`, `outline`, `twotone`
- Scales with SwiftUI's `.font()` modifier — no fixed sizes
- Responds to `.foregroundColor()` / `.tint()` for tintable variants
- Global variant control via `.iconVariant(_:)` on any ancestor view
- Per-icon variant override via `.variant(_:)`
- Full Dynamic Type accessibility scaling
- Pure SwiftUI — no UIKit dependencies

---

## Installation

Add the package in Xcode via **File → Add Package Dependencies**:

```
https://github.com/Ajmalleonard/iconsax-swiftui
```

Or in `Package.swift`:

```swift
.package(url: "https://github.com/Ajmalleonard/iconsax-swiftui", from: "1.0.0")
```

Then add `IconsaxSwiftUI` to your target's dependencies.

---

## Usage

```swift
import SwiftUI
import IconsaxSwiftUI
```

### Basic — scales with `.font()`, tinted with `.foregroundColor()`

```swift
HStack {
    Iconsax("home")
    Text("Dashboard")
}
.font(.title)
.foregroundColor(.blue)
// Icon automatically renders at title scale (28pt) in blue
```

### Global variant — set once, applies everywhere

```swift
ContentView()
    .iconVariant(.bold) // All Iconsax icons in this hierarchy use the bold variant
```

### Per-icon override — bypass the global setting

```swift
HStack(spacing: 20) {
    Iconsax("search-normal")          // inherits global .linear
    Iconsax("setting")
        .variant(.bulk)               // always renders as .bulk
    Iconsax("heart")
        .variant(.twotone)            // always renders as .twotone
}
.iconVariant(.linear)
```

### Explicit size — for custom font sizes

Since SwiftUI's `Font` type doesn't expose raw point sizes for `.system(size:)` fonts,
use the `size:` parameter when you need a precise match:

```swift
HStack {
    Iconsax("home", size: 40)
    Text("Home")
        .font(.system(size: 40))
}
```

---

## Variants

| Variant | Rendering | Tintable | Description |
|---|---|---|---|
| `.linear` | Template | ✅ | Clean single-stroke outline |
| `.bold` | Template | ✅ | Filled, thick strokes |
| `.broken` | Template | ✅ | Outline with a broken segment |
| `.outline` | Template | ✅ | Slightly thicker outline |
| `.bulk` | Original | ❌ | Two-layer fill with opacity variation |
| `.twotone` | Original | ❌ | Two-tone stroke style |

> **Note:** `.bulk` and `.twotone` render with their original SVG colors to preserve
> the multi-layer visual effect. They don't respond to `.foregroundColor()`.

---

## Icon Names

Icon names match the original Iconsax naming convention (lowercase, hyphenated):

```swift
Iconsax("home")
Iconsax("search-normal")
Iconsax("setting-2")
Iconsax("arrow-circle-right")
Iconsax("music-square-add")
```

---

## Building the Asset Catalog

The `Media.xcassets` catalog is pre-built and included. To regenerate it from
the source SVGs (e.g. after updating icons), run:

```bash
python3 scripts/build_xcassets.py
```

This reads from `assets/icons/<variant>/<name>.svg` and generates
`Sources/IconsaxSwiftUI/Resources/Media.xcassets/`.

---

## License

Iconsax icon design and art assets are owned by [Vusax](https://vusax.com) / [Iconsax](https://iconsax.io).
The SwiftUI wrapper code and package architecture are released under the [MIT License](LICENSE).
