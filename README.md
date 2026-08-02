# IconsaxSwiftUI

A native SwiftUI library providing vector access to the [Iconsax](https://iconsax.io) icon set (~900 icons across 6 visual variants, 5,400+ vector assets).

Built for iOS and Apple platforms with native font scaling (`.font()`), environment-driven variant cascading (`.iconVariant(_:)`), per-view overrides (`.variant(_:)`), and Dynamic Type support.

> **Credits:** Original icon designs and art assets created by [Vusax](https://vusax.com) ([iconsax.io](https://iconsax.io)). This Swift Package provides native SwiftUI integration for iOS developers.

---

## Features

- **900+ vector icons** in 6 styles: `linear`, `outline`, `bold`, `broken`, `bulk`, `twotone`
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

### Basic Example
```swift
HStack {
    Iconsax("home")
    Text("Dashboard")
}
.font(.title)
.foregroundColor(.blue)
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
        .variant(.bulk)                 // Overrides to .bulk
}
.iconVariant(.linear)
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
| `.bulk` | Original | No | Two-layer fill with opacity variation |
| `.twotone` | Original | No | Dual-stroke color design |

---

## License

The SwiftUI wrapper code and package architecture are released under the [MIT License](LICENSE).
Icon design and art assets belong to [Vusax](https://vusax.com) / [Iconsax](https://iconsax.io).
