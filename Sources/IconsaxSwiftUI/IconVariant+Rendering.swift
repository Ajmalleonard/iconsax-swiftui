import SwiftUI

extension IconVariant {
    /// Whether this variant should be rendered as a template image.
    ///
    /// Mathematically, all Iconsax variants (including `.bulk` and `.twotone`) achieve
    /// their two-layer appearance using vector path opacity (e.g. `opacity="0.4"`
    /// on the accent path, `opacity="1.0"` on the primary path).
    ///
    /// Template rendering in Apple's vector rendering engine preserves these path opacity
    /// channels while applying `.foregroundColor()` / `.tint()`. This means bulk and twotone
    /// icons render with **100% color tint** on the primary paths and a **matching 40% translucent tint**
    /// on the accent paths — making all 6 variants 100% colorable in any custom color!
    public var usesTemplateRendering: Bool {
        return true
    }
}
