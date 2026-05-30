//
//  ContentView.swift
//  Wordle
//
//  Created by Kevin Gilbert on 3/23/22.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        if appState.hasCompletedOnboarding {
            HomeView()
                .transition(.opacity)
        } else {
            OnboardingView()
                .transition(.opacity)
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(AppState())
}
