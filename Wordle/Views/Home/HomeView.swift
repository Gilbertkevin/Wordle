import SwiftUI

struct HomeView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        TabView {
            TodayView(appState: appState)
                .tabItem {
                    Label("Today", systemImage: "sun.max.fill")
                }

            TimelineView()
                .tabItem {
                    Label("Timeline", systemImage: "calendar")
                }

            BrowseView()
                .tabItem {
                    Label("Browse", systemImage: "square.grid.2x2.fill")
                }

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
        }
        .tint(Color.primaryBrand)
    }
}

#Preview {
    let state = AppState()
    state.babyBirthDate = Calendar.current.date(byAdding: .day, value: -21, to: Date())
    state.hasCompletedOnboarding = true
    return HomeView()
        .environmentObject(state)
}
