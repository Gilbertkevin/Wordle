import SwiftUI

struct DailyTipCard: View {
    let tip: Tip
    @State private var isExpanded = false

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Today's Tip")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(Color.tipHighlight.opacity(0.9))
                        .tracking(1.5)
                        .textCase(.uppercase)
                    Text(tip.title)
                        .font(.headline)
                        .foregroundStyle(.primary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer(minLength: 8)
                Image(systemName: "lightbulb.fill")
                    .font(.title2)
                    .foregroundStyle(Color.tipHighlight)
            }

            CategoryBadge(category: tip.category)

            if isExpanded {
                Text(tip.body)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                    .transition(.opacity.combined(with: .move(edge: .top)))
            }

            Button(action: { withAnimation(.easeInOut(duration: 0.25)) { isExpanded.toggle() } }) {
                HStack(spacing: 4) {
                    Text(isExpanded ? "Show less" : "Read more")
                        .font(.caption.weight(.semibold))
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .font(.caption.weight(.semibold))
                }
                .foregroundStyle(Color.primaryBrand)
            }
            .buttonStyle(.plain)
        }
        .padding(20)
        .cardStyle()
    }
}
