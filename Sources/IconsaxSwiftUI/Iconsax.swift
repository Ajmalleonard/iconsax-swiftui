import SwiftUI

// MARK: - Iconsax

/// A SwiftUI view that renders an Iconsax icon, scaling with the ambient `.font()`
/// and responding to `.foregroundColor()` and `.foregroundStyle()`.
///
/// ## Basic Usage
/// ```swift
/// // Inherits font size and foreground color from the environment
/// HStack {
///     Iconsax("home")
///     Text("Dashboard")
/// }
/// .font(.title)
/// .foregroundColor(.blue)
/// ```
///
/// ## Global Variant
/// ```swift
/// ContentView()
///     .iconVariant(.bold) // All icons in this hierarchy use the bold variant
/// ```
///
/// ## Per-Icon Override
/// ```swift
/// Iconsax("setting")
///     .variant(.bulk) // This icon always renders as bulk, ignoring the global setting
/// ```
///
/// ## Explicit Size
/// Use the `size:` parameter when you need precise control independent of the
/// ambient font (e.g. matching a `.font(.system(size: 40))` text):
/// ```swift
/// Iconsax("home", size: 40)
/// ```
public struct Iconsax: View {

    // MARK: Environment

    @Environment(\.font) private var ambientFont
    @Environment(\.iconVariant) private var globalVariant
    @Environment(\.iconVariantOverride) private var localOverride
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    // MARK: Stored Properties

    private let name: String
    private let explicitSize: CGFloat?

    // MARK: Init

    /// Creates an Iconsax icon view.
    ///
    /// - Parameters:
    ///   - name: The Iconsax icon name (e.g. `"home"`, `"search-status"`, `"setting-2"`).
    ///           Case-insensitive. Spaces are converted to hyphens automatically.
    ///   - size: An optional explicit point size. When provided, it takes precedence over
    ///           the ambient `.font()` size. Use this when the icon should match a specific
    ///           numeric size (e.g. `Iconsax("home", size: 40)` alongside `.font(.system(size: 40))`).
    public init(_ name: String, size: CGFloat? = nil) {
        self.name = name
            .lowercased()
            .trimmingCharacters(in: .whitespaces)
            .replacingOccurrences(of: " ", with: "-")
        self.explicitSize = size
    }

    // MARK: Body

    public var body: some View {
        let variant = localOverride ?? globalVariant
        let assetName = "\(name)_\(variant.rawValue)"
        let size = explicitSize ?? resolvedSize(for: ambientFont)

        Image(assetName, bundle: .module)
            .resizable()
            .renderingMode(.template)
            .scaledToFit()
            .frame(width: size, height: size)
    }

    // MARK: Font Size Resolution

    /// Resolves the ambient `Font` to a concrete point size for the icon frame.
    private func resolvedSize(for font: Font?) -> CGFloat {
        guard let font else { return 24 }

        switch font {
        case .largeTitle:   return scaleIfNeeded(34)
        case .title:        return scaleIfNeeded(28)
        case .title2:       return scaleIfNeeded(22)
        case .title3:       return scaleIfNeeded(20)
        case .headline:     return scaleIfNeeded(17)
        case .body:         return scaleIfNeeded(17)
        case .callout:      return scaleIfNeeded(16)
        case .subheadline:  return scaleIfNeeded(15)
        case .footnote:     return scaleIfNeeded(13)
        case .caption:      return scaleIfNeeded(12)
        case .caption2:     return scaleIfNeeded(11)
        default:            return scaleIfNeeded(24)
        }
    }

    /// Scales a base point size proportionally based on the current Dynamic Type size.
    private func scaleIfNeeded(_ base: CGFloat) -> CGFloat {
        let multiplier: CGFloat
        switch dynamicTypeSize {
        case .xSmall:           multiplier = 0.82
        case .small:            multiplier = 0.88
        case .medium:           multiplier = 0.94
        case .large:            multiplier = 1.00
        case .xLarge:           multiplier = 1.12
        case .xxLarge:          multiplier = 1.24
        case .xxxLarge:         multiplier = 1.35
        case .accessibility1:   multiplier = 1.59
        case .accessibility2:   multiplier = 1.88
        case .accessibility3:   multiplier = 2.24
        case .accessibility4:   multiplier = 2.64
        case .accessibility5:   multiplier = 3.12
        @unknown default:       multiplier = 1.00
        }
        return (base * multiplier).rounded()
    }
}
