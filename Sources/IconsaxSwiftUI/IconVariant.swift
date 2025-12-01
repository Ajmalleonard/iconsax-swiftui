import SwiftUI

// MARK: - IconVariant

/// The visual style variant of an Iconsax icon.
///
/// Each variant maps directly to the folder structure in the Iconsax asset library:
/// - ``bold`` — filled, thick strokes
/// - ``broken`` — outline style with a broken segment
/// - ``bulk`` — two-layer fill with opacity variation (preserves original colors)
/// - ``linear`` — clean single-stroke outline
/// - ``outline`` — slightly thicker outline
/// - ``twotone`` — two-tone stroke style (preserves original colors)
public enum IconVariant: String, CaseIterable, Sendable, Hashable {
    case bold
    case broken
    case bulk
    case linear
    case outline
    case twotone
}
