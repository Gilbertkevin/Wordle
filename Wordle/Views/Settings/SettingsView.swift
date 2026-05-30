import SwiftUI
import UserNotifications

struct SettingsView: View {
    @EnvironmentObject var appState: AppState
    @State private var showingResetAlert = false
    @State private var notificationsEnabled = false

    var body: some View {
        NavigationStack {
            ZStack {
                Color.appBackground.ignoresSafeArea()

                Form {
                    babySection
                    notificationsSection
                    aboutSection
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.large)
            .onAppear(perform: checkNotificationStatus)
            .alert("Reset app?", isPresented: $showingResetAlert) {
                Button("Reset", role: .destructive) {
                    NotificationService.shared.cancelAll()
                    withAnimation { appState.reset() }
                }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("This will clear your baby's birth date and restart onboarding.")
            }
        }
    }

    private var babySection: some View {
        Section {
            if let birthDate = appState.babyBirthDate {
                HStack {
                    Label("Baby's Birthday", systemImage: "birthday.cake.fill")
                    Spacer()
                    Text(birthDate, style: .date)
                        .foregroundStyle(.secondary)
                }

                HStack {
                    Label("Postpartum Week", systemImage: "calendar.circle.fill")
                    Spacer()
                    Text("Week \(appState.weeksPostpartum)")
                        .foregroundStyle(.secondary)
                }

                HStack {
                    Label("Days Since Birth", systemImage: "clock.fill")
                    Spacer()
                    Text("Day \(appState.daysSinceBirth)")
                        .foregroundStyle(.secondary)
                }
            }

            Button(role: .destructive, action: { showingResetAlert = true }) {
                Label("Change Birth Date", systemImage: "arrow.counterclockwise")
            }
        } header: {
            Text("Your Journey")
        }
    }

    private var notificationsSection: some View {
        Section {
            HStack {
                Label("Daily Tip Reminder", systemImage: "bell.fill")
                Spacer()
                Text(notificationsEnabled ? "8:00 AM daily" : "Off")
                    .foregroundStyle(.secondary)
                    .font(.subheadline)
            }

            if !notificationsEnabled {
                Button(action: enableNotifications) {
                    Label("Enable Notifications", systemImage: "bell.badge.fill")
                }
                .foregroundStyle(Color.primaryBrand)
            }
        } header: {
            Text("Notifications")
        } footer: {
            Text("You'll receive a daily reminder at 8 AM with today's tip.")
        }
    }

    private var aboutSection: some View {
        Section {
            HStack {
                Label("App", systemImage: "info.circle.fill")
                Spacer()
                Text("Beside Her")
                    .foregroundStyle(.secondary)
            }
            HStack {
                Label("Tips Included", systemImage: "lightbulb.fill")
                Spacer()
                Text("\(TipContent.allTips.count)")
                    .foregroundStyle(.secondary)
            }
            HStack {
                Label("Weeks Covered", systemImage: "calendar")
                Spacer()
                Text("\(PostpartumContent.allWeeks.count) stages")
                    .foregroundStyle(.secondary)
            }
        } header: {
            Text("About")
        } footer: {
            Text("Content based on evidence-based postpartum research and maternal health guidelines. Not a substitute for professional medical advice.")
                .font(.caption)
        }
    }

    private func checkNotificationStatus() {
        UNUserNotificationCenter.current().getPendingNotificationRequests { requests in
            DispatchQueue.main.async {
                notificationsEnabled = requests.contains { $0.identifier == "dailyTip" }
            }
        }
    }

    private func enableNotifications() {
        let week = PostpartumContent.week(for: appState.weeksPostpartum)
        let tip = week.dadTips.first ?? TipContent.fallbackTip
        NotificationService.shared.requestPermissionAndSchedule(tip: tip)
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            checkNotificationStatus()
        }
    }
}

#Preview {
    let state = AppState()
    state.babyBirthDate = Calendar.current.date(byAdding: .day, value: -21, to: Date())
    return SettingsView()
        .environmentObject(state)
}
