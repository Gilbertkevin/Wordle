import SwiftUI

struct TodayView: View {
    @EnvironmentObject var appState: AppState
    @StateObject private var viewModel: HomeViewModel

    init(appState: AppState) {
        _viewModel = StateObject(wrappedValue: HomeViewModel(appState: appState))
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.appBackground.ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 16) {
                        greetingHeader
                            .padding(.horizontal, 20)
                            .padding(.top, 8)

                        WeekSummaryCard(
                            week: viewModel.currentWeek,
                            weeksPostpartum: appState.weeksPostpartum
                        )
                        .padding(.horizontal, 16)

                        DailyTipCard(tip: viewModel.todaysTip)
                            .padding(.horizontal, 16)

                        NavigationLink(destination: WeekDetailView(week: viewModel.currentWeek)) {
                            HStack {
                                Text("See full \(viewModel.currentWeek.weekLabel) guide")
                                    .font(.subheadline.weight(.semibold))
                                Spacer()
                                Image(systemName: "arrow.right")
                                    .font(.subheadline.weight(.semibold))
                            }
                            .foregroundStyle(Color.primaryBrand)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 14)
                            .cardStyle()
                            .padding(.horizontal, 16)
                        }
                        .buttonStyle(.plain)

                        momExperiencePreview
                            .padding(.horizontal, 16)
                            .padding(.bottom, 24)
                    }
                }
            }
            .navigationTitle("Today")
            .navigationBarTitleDisplayMode(.large)
            .onAppear { viewModel.refresh() }
        }
    }

    private var greetingHeader: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(greetingText)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Text("Day \(appState.daysSinceBirth) of your journey")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }
            Spacer()
        }
    }

    private var greetingText: String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 5..<12: return "Good morning, Dad"
        case 12..<17: return "Good afternoon, Dad"
        case 17..<21: return "Good evening, Dad"
        default:      return "Still up, Dad?"
        }
    }

    private var momExperiencePreview: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("What she may be experiencing")
                .font(.headline)
                .foregroundStyle(.primary)
                .padding(.horizontal, 4)

            VStack(alignment: .leading, spacing: 8) {
                ForEach(Array(viewModel.currentWeek.momExperiences.prefix(3)), id: \.self) { experience in
                    HStack(alignment: .top, spacing: 10) {
                        Circle()
                            .fill(Color.primaryBrand)
                            .frame(width: 6, height: 6)
                            .padding(.top, 6)
                        Text(experience)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
            .padding(16)
            .cardStyle()

            NavigationLink(destination: WeekDetailView(week: viewModel.currentWeek)) {
                Text("See all \(viewModel.currentWeek.momExperiences.count) experiences →")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(Color.primaryBrand)
                    .padding(.horizontal, 4)
            }
        }
    }
}

#Preview {
    let state = AppState()
    state.babyBirthDate = Calendar.current.date(byAdding: .day, value: -14, to: Date())
    state.hasCompletedOnboarding = true
    return TodayView(appState: state)
        .environmentObject(state)
}
