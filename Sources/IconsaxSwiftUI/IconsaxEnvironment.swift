import SwiftUI

// MARK: - Global Variant Environment Key

/// Environment key that controls the global icon variant for an entire view hierarchy.
private struct IconVariantEnvironmentKey: EnvironmentKey {
    /// Default is `.linear` — the most universally neutral Iconsax style.
    static let defaultValue: IconVariant = .linear
}

extension EnvironmentValues {
    /// The active global variant applied to all `Iconsax` views in this hierarchy.
    ///
    /// Set this at any level using `.iconVariant(_:)` and all descendant icons
    /// will automatically inherit the specified style.
    public var iconVariant: IconVariant {
        get { self[IconVariantEnvironmentKey.self] }
        set { self[IconVariantEnvironmentKey.self] = newValue }
    }
}

// MARK: - Local Override Environment Key

/// Environment key that overrides the global variant for a specific icon or subtree.
///
/// This is an `Optional<IconVariant>`. When `nil`, the icon falls through to the
/// global `iconVariant`. When set, it takes precedence locally.
struct IconVariantOverrideKey: EnvironmentKey {
    static let defaultValue: IconVariant? = nil
}

extension EnvironmentValues {
    /// A local variant override that takes precedence over the global `iconVariant`.
    ///
    /// Set via `.variant(_:)` on an `Iconsax` view or any parent container.
    var iconVariantOverride: IconVariant? {
        get { self[IconVariantOverrideKey.self] }
        set { self[IconVariantOverrideKey.self] = newValue }
    }
}

// MARK: - View Modifiers

extension View {
    /// Sets the global icon variant for all `Iconsax` views in this view hierarchy.
    ///
    /// This works exactly like SwiftUI's built-in `.font(_:)` modifier — it cascades
    /// down to all descendant `Iconsax` views automatically.
    ///
    /// ```swift
    /// VStack {
    ///     Iconsax("home")   // renders as .linear
    ///     Iconsax("search") // renders as .linear
    /// }
    /// .iconVariant(.linear)
    /// ```
    public func iconVariant(_ variant: IconVariant) -> some View {
        environment(\.iconVariant, variant)
    }

    /// Overrides the variant for this specific `Iconsax` view (or any `Iconsax` in the subtree).
    ///
    /// Apply directly to an `Iconsax` view to bypass the global `.iconVariant` hierarchy.
    /// Cascades down like all environment values — wrap in a `Group` if you need to
    /// scope it to a single icon precisely.
    ///
    /// ```swift
    /// HStack {
    ///     Iconsax("home")               // inherits global .linear
    ///     Iconsax("setting")
    ///         .variant(.bulk)            // always renders as .bulk regardless of global setting
    /// }
    /// .iconVariant(.linear)
    /// ```
    public func variant(_ variant: IconVariant) -> some View {
        environment(\.iconVariantOverride, variant)
    }
}
