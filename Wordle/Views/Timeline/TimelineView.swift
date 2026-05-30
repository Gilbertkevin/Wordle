import SwiftUI

struct TimelineView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        NavigationStack {
            ZStack {
                Color.appBackground.ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 0) {
                        subtitleBanner
                            .padding(.horizontal, 16)
                            .padding(.top, 8)
                            .padding(.bottom, 16)

                        LazyVStack(spacing: 0) {
                            ForEach(Array(PostpartumContent.allWeeks.enumerated()), id: \.element.id) { index, week in
                                NavigationLink(destination: WeekDetailView(week: week)) {
                                    timelineRow(week: week, index: index)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.bottom, 24)
                    }
                }
            }
            .navigationTitle("Timeline")
            .navigationBarTitleDisplayMode(.large)
        }
    }

    private var subtitleBanner: some View {
        Text("Understand the full postpartum journey — what she's experiencing and how you can help at each stage.")
            .font(.subheadline)
            .foregroundStyle(.secondary)
            .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func timelineRow(week: PostpartumWeek, index: Int) -> some View {
        HStack(alignment: .top, spacing: 16) {
            timelineConnector(index: index)

            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(week.weekLabel)
                            .font(.headline)
                            .foregroundStyle(.primary)
                        Text("\(week.momExperiences.count) experiences · \(week.dadTips.count) tips")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    if week.id == appState.weeksPostpartum ||
                       (appState.weeksPostpartum >= 12 && week.id == 12) ||
                       (appState.weeksPostpartum == 5 && week.id == 6) ||
                       (appState.weeksPostpartum == 7 && week.id == 8) {
                        Text("NOW")
                            .font(.caption.weight(.bold))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.primaryBrand)
                            .clipShape(Capsule())
                    }
                    Image(systemName: "chevron.right")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.tertiary)
                }

                Text(week.emotionalFocus)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(16)
            .cardStyle()
        }
        .padding(.bottom, 12)
    }

    private func timelineConnector(index: Int) -> some View {
        VStack(spacing: 0) {
            if index > 0 {
                Rectangle()
                    .fill(Color.primaryBrand.opacity(0.2))
                    .frame(width: 2, height: 24)
            } else {
                Spacer().frame(height: 24)
            }

            Circle()
                .fill(Color.primaryBrand)
                .frame(width: 12, height: 12)

            if index < PostpartumContent.allWeeks.count - 1 {
                Rectangle()
                    .fill(Color.primaryBrand.opacity(0.2))
                    .frame(width: 2)
            }
        }
        .frame(width: 12)
        .padding(.top, 24)
    }
}

#Preview {
    let state = AppState()
    state.babyBirthDate = Calendar.current.date(byAdding: .day, value: -21, to: Date())
    return TimelineView()
        .environmentObject(state)
}
