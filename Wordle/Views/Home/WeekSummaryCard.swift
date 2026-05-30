import SwiftUI

struct WeekSummaryCard: View {
    let week: PostpartumWeek
    let weeksPostpartum: Int

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(week.weekLabel.uppercased())
                        .font(.caption.weight(.bold))
                        .foregroundStyle(Color.primaryBrand.opacity(0.7))
                        .tracking(1.5)
                    Text("Postpartum")
                        .font(.title2.weight(.bold))
                        .foregroundStyle(.primary)
                }
                Spacer()
                weekBadge
            }

            Divider()

            VStack(alignment: .leading, spacing: 10) {
                focusRow(icon: "heart.fill", color: .primaryBrand, text: week.emotionalFocus)
                focusRow(icon: "hands.sparkles.fill", color: .secondaryAccent, text: week.physicalFocus)
            }
        }
        .padding(20)
        .cardStyle()
    }

    private var weekBadge: some View {
        Text("Week \(weeksPostpartum)")
            .font(.caption.weight(.semibold))
            .foregroundStyle(Color.primaryBrand)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(Color.primaryBrand.opacity(0.1))
            .clipShape(Capsule())
    }

    private func focusRow(icon: String, color: Color, text: String) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: icon)
                .font(.caption.weight(.semibold))
                .foregroundStyle(color)
                .frame(width: 16, height: 16)
                .padding(.top, 2)
            Text(text)
                .font(.subheadline)
                .foregroundStyle(.primary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}
