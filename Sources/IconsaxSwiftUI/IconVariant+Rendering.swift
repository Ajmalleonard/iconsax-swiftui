import SwiftUI

extension IconVariant {
    /// Whether this variant should be rendered as a template image.
    ///
    /// Template rendering allows the icon to be tinted by SwiftUI's
    /// `.foregroundColor(_:)` / `.foregroundStyle(_:)` / `.tint(_:)` modifiers.
    ///
    /// - `.bulk` and `.twotone` preserve their original SVG colors (multi-layer opacity
    ///   and dual-stroke coloring), so they use `.original` rendering mode.
    /// - All other variants (`.bold`, `.broken`, `.linear`, `.outline`) are single-color
    ///   stroke/fill icons that look correct as template images.
    var usesTemplateRendering: Bool {
        switch self {
        case .bulk, .twotone:
            return false
        case .bold, .broken, .linear, .outline:
            return true
        }
    }
}
