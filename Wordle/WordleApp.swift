//
//  WordleApp.swift
//  Wordle
//
//  Created by Kevin Gilbert on 3/23/22.
//

import SwiftUI

@main
struct WordleApp: App {
    @StateObject private var appState = AppState()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appState)
        }
    }
}
