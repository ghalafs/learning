//
//  LearningTrackerApp.swift
//  learning
//
//  Created by Ghala Alsalem on 19/10/2025.
//

import SwiftUI

@main
struct LearningTrackerApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationView {
                WelcomeView()
                    .preferredColorScheme(.dark)
            }
        }
    }
}
