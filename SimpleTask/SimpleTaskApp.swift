//
//  SimpleTaskApp.swift
//  SimpleTask
//
//  Created by Taylor on 12/14/25.
//

import SwiftUI

@main
struct SimpleTaskApp: App {
    @StateObject private var taskStore = TaskStore()
    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false
    
    var body: some Scene {
        WindowGroup {
            if hasSeenOnboarding {
                ContentView()
                    .environmentObject(taskStore)
            } else {
                OnboardingView(hasSeenOnboarding: $hasSeenOnboarding)
            }
        }
    }
}
