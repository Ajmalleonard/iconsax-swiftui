# IconsaxSwiftUI

A native SwiftUI library providing vector access to the [Iconsax](https://iconsax.io) icon set (~900 icons across 6 visual variants, 5,400+ vector assets).

Built for iOS and Apple platforms with native font scaling (`.font()`), environment-driven variant cascading (`.iconVariant(_:)`), per-view overrides (`.variant(_:)`), and Dynamic Type support.

> **Credits:** Original icon designs and art assets created by [Vusax](https://vusax.com) ([iconsax.io](https://iconsax.io)). This Swift Package provides native SwiftUI integration for iOS developers.

---

## Features

- **900+ vector icons** in 6 styles: `linear`, `outline`, `bold`, `broken`, `bulk`, `twotone`
- **100% Colorable & Tintable:** All 6 variants — including `.bulk` and `.twotone` — respond to `.foregroundColor()` and `.tint()` while preserving their mathematical two-tone path opacity contrast.
- **Native Font Scaling:** Responds to `.font()` modifier — title, body, caption, or custom point sizes
- **Environment Cascading:** Set `.iconVariant(_:)` on any parent view to style all descendant icons
- **Local Overrides:** Override specific icons via `.variant(_:)`
- **Dynamic Type:** Full accessibility scaling curve support
- **Lightweight:** Single-scale vector asset catalogs compiled directly into `Assets.car`

---

## Installation

### Xcode Package Manager
Add the package dependency in Xcode (**File → Add Package Dependencies**):

```
https://github.com/Ajmalleonard/iconsax-swiftui
```

### Swift Package Manager (`Package.swift`)
```swift
dependencies: [
    .package(url: "https://github.com/Ajmalleonard/iconsax-swiftui", from: "1.0.0")
]
```

---

## Usage

```swift
import SwiftUI
import IconsaxSwiftUI
```

### Basic Example — Tintable in Any Color
```swift
HStack {
    Iconsax("home")
    Text("Dashboard")
}
.font(.title)
.foregroundColor(.blue) // Tints all variants — solid, bulk & twotone — in blue!
```

### Global Variant
```swift
ContentView()
    .iconVariant(.bold) // Applies .bold to all child Iconsax views
```

### Per-Icon Override
```swift
HStack(spacing: 20) {
    Iconsax("search-normal")            // Uses global variant
    Iconsax("setting")
        .variant(.bulk)                 // Overrides to .bulk (tinted in active foreground color)
    Iconsax("heart")
        .variant(.twotone)              // Overrides to .twotone (tinted in active foreground color)
}
.iconVariant(.linear)
.foregroundColor(.indigo)
```

### Explicit Sizing
```swift
Iconsax("home", size: 40)
```

---

## Variant Reference

| Variant | Rendering | Tintable | Description |
|---|---|---|---|
| `.linear` | Template | Yes | Single-stroke outline (default) |
| `.bold` | Template | Yes | Solid filled stroke |
| `.broken` | Template | Yes | Outline with broken accent segment |
| `.outline` | Template | Yes | Thicker stroke outline |
| `.bulk` | Template | Yes | Solid fill + 40% opacity accent tint |
| `.twotone` | Template | Yes | Outline stroke + 40% opacity accent tint |

---

## License

The SwiftUI wrapper code and package architecture are released under the [MIT License](LICENSE).
Icon design and art assets belong to [Vusax](https://vusax.com) / [Iconsax](https://iconsax.io).
