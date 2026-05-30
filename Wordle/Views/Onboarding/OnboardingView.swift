import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var appState: AppState
    @State private var selectedDate = Date()
    @State private var showingDatePicker = false

    private let earliest = Calendar.current.date(byAdding: .day, value: -365, to: Date()) ?? Date()

    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 0) {
                    heroSection
                        .padding(.top, 60)
                        .padding(.bottom, 40)

                    VStack(spacing: 24) {
                        VStack(spacing: 8) {
                            Text("When was your baby born?")
                                .font(.title3.weight(.semibold))
                                .foregroundStyle(.primary)
                            Text("We'll tailor tips to where you are in the postpartum journey.")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 32)
                        }

                        DatePicker(
                            "Baby's birthday",
                            selection: $selectedDate,
                            in: earliest...Date(),
                            displayedComponents: .date
                        )
                        .datePickerStyle(.graphical)
                        .tint(Color.primaryBrand)
                        .padding(.horizontal, 16)
                        .cardStyle()
                        .padding(.horizontal, 16)

                        Button(action: beginJourney) {
                            Text("Let's Begin")
                                .font(.headline)
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(Color.primaryBrand)
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                        .padding(.horizontal, 24)
                        .padding(.bottom, 40)
                    }
                }
            }
        }
    }

    private var heroSection: some View {
        VStack(spacing: 20) {
            ZStack {
                Circle()
                    .fill(Color.primaryBrand.opacity(0.1))
                    .frame(width: 120, height: 120)
                Image(systemName: "figure.2.and.child.holdinghands")
                    .font(.system(size: 52))
                    .foregroundStyle(Color.primaryBrand)
            }

            VStack(spacing: 8) {
                Text("Beside Her")
                    .font(.largeTitle.weight(.bold))
                    .foregroundStyle(Color.primaryBrand)
                Text("Your daily guide to supporting\nyour partner through postpartum")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
        }
        .padding(.horizontal, 24)
    }

    private func beginJourney() {
        appState.babyBirthDate = selectedDate
        let week = PostpartumContent.week(for: appState.weeksPostpartum)
        let tip = TipContent.week1Tips.first ?? TipContent.fallbackTip
        NotificationService.shared.requestPermissionAndSchedule(tip: tip)
        withAnimation(.easeInOut(duration: 0.4)) {
            appState.hasCompletedOnboarding = true
        }
    }
}

#Preview {
    OnboardingView()
        .environmentObject(AppState())
}
