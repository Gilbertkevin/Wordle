import SwiftUI

struct CategoryBadge: View {
    let category: TipCategory

    var body: some View {
        Label(category.rawValue, systemImage: category.systemImage)
            .font(.caption.weight(.semibold))
            .foregroundStyle(category.color)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(category.color.opacity(0.12))
            .clipShape(Capsule())
    }
}
