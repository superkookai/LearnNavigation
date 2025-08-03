//
//  LearnNavigationApp.swift
//  LearnNavigation
//
//  Created by Weerawut Chaiyasomboon on 03/08/2568.
//

import SwiftUI

@main
struct LearnNavigationApp: App {
    @State private var selection: AppScreen?
    
    var body: some Scene {
        WindowGroup {
            ContentView(selection: $selection)
        }
    }
}
