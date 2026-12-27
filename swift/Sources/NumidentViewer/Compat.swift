import SwiftUI

// The app builds for macOS 13+ and, as a separate build, for macOS 12. These wrappers use
// the macOS 13 views where they exist and plain stacks on macOS 12, so the 13+ app looks
// the same as before.

private struct RowSpacingKey: EnvironmentKey { static let defaultValue: CGFloat? = nil }
private struct RowAlignmentKey: EnvironmentKey { static let defaultValue = VerticalAlignment.center }

private extension EnvironmentValues {
    var compatRowSpacing: CGFloat? {
        get { self[RowSpacingKey.self] }
        set { self[RowSpacingKey.self] = newValue }
    }
    var compatRowAlignment: VerticalAlignment {
        get { self[RowAlignmentKey.self] }
        set { self[RowAlignmentKey.self] = newValue }
    }
}

/// `Grid` on macOS 13+. On macOS 12, a VStack of rows; give label columns a width with
/// `gridColumn(width:alignment:)` so the rows line up.
struct CompatGrid<Content: View>: View {
    var alignment: Alignment
    var horizontalSpacing: CGFloat?
    var verticalSpacing: CGFloat?
    var content: Content

    init(alignment: Alignment = .center, horizontalSpacing: CGFloat? = nil, verticalSpacing: CGFloat? = nil,
         @ViewBuilder content: () -> Content) {
        self.alignment = alignment
        self.horizontalSpacing = horizontalSpacing
        self.verticalSpacing = verticalSpacing
        self.content = content()
    }

    var body: some View {
        if #available(macOS 13, *) {
            Grid(alignment: alignment, horizontalSpacing: horizontalSpacing,
                 verticalSpacing: verticalSpacing) { content }
        } else {
            VStack(alignment: alignment.horizontal, spacing: verticalSpacing) { content }
                .environment(\.compatRowSpacing, horizontalSpacing)
                .environment(\.compatRowAlignment, alignment.vertical)
        }
    }
}

/// `GridRow` on macOS 13+, an HStack on macOS 12.
struct CompatGridRow<Content: View>: View {
    var content: Content
    init(@ViewBuilder content: () -> Content) { self.content = content() }
    @Environment(\.compatRowSpacing) private var spacing
    @Environment(\.compatRowAlignment) private var alignment

    var body: some View {
        if #available(macOS 13, *) {
            GridRow { content }
        } else {
            HStack(alignment: alignment, spacing: spacing) { content }
        }
    }
}

extension View {
    /// On macOS 13+ sets the grid column's alignment. On macOS 12 fixes the cell's width,
    /// which lines up the column across rows.
    @ViewBuilder
    func gridColumn(width: CGFloat, alignment: HorizontalAlignment = .leading) -> some View {
        if #available(macOS 13, *) {
            gridColumnAlignment(alignment)
        } else {
            frame(width: width, alignment: Alignment(horizontal: alignment, vertical: .center))
        }
    }

    /// A cell, such as a divider, that spans the grid without widening it. Plain on macOS 12.
    @ViewBuilder
    func gridFullWidth() -> some View {
        if #available(macOS 13, *) { gridCellUnsizedAxes(.horizontal) } else { self }
    }
}
