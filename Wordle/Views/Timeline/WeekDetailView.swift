import SwiftUI

struct WeekDetailView: View {
    let week: PostpartumWeek

    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    weekHeader
                        .padding(.horizontal, 16)
                        .padding(.top, 8)

                    momExperiencesSection
                        .padding(.horizontal, 16)

                    dadTipsSection
                        .padding(.horizontal, 16)
                        .padding(.bottom, 24)
                }
            }
        }
        .navigationTitle(week.weekLabel)
        .navigationBarTitleDisplayMode(.large)
    }

    private var weekHeader: some View {
        VStack(alignment: .leading, spacing: 12) {
            focusRow(icon: "heart.fill", color: .primaryBrand,
                     label: "Emotional focus", text: week.emotionalFocus)
            focusRow(icon: "hands.sparkles.fill", color: .secondaryAccent,
                     label: "Physical focus", text: week.physicalFocus)
        }
        .padding(16)
        .cardStyle()
    }

    private func focusRow(icon: String, color: Color, label: String, text: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .foregroundStyle(color)
                .frame(width: 20)
            VStack(alignment: .leading, spacing: 2) {
                Text(label.uppercased())
                    .font(.caption.weight(.bold))
                    .foregroundStyle(color.opacity(0.8))
                    .tracking(1)
                Text(text)
                    .font(.subheadline)
                    .foregroundStyle(.primary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    private var momExperiencesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("What she may be experiencing", systemImage: "person.fill")
                .font(.headline)
                .foregroundStyle(.primary)

            VStack(alignment: .leading, spacing: 0) {
                ForEach(Array(week.momExperiences.enumerated()), id: \.offset) { index, experience in
                    HStack(alignment: .top, spacing: 12) {
                        Circle()
                            .fill(Color.primaryBrand)
                            .frame(width: 7, height: 7)
                            .padding(.top, 6)
                        Text(experience)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(.vertical, 8)
                    .padding(.horizontal, 16)

                    if index < week.momExperiences.count - 1 {
                        Divider()
                            .padding(.leading, 35)
                    }
                }
            }
            .cardStyle()
        }
    }

    private var dadTipsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("Your tips for this week", systemImage: "lightbulb.fill")
                .font(.headline)
                .foregroundStyle(.primary)

            VStack(spacing: 8) {
                ForEach(week.dadTips) { tip in
                    TipRowView(tip: tip)
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        WeekDetailView(week: PostpartumContent.week1)
    }
}
