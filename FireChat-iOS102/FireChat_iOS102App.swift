//
//  FireChat_iOS102App.swift
//  FireChat-iOS102
//
//  Created by Jon Toussaint on 10/26/25.
//

import FirebaseCore
import SwiftUI

@main
struct FireChat_iOS102App: App {
    @State private var authManager: AuthManager

    init() {
        FirebaseApp.configure()
        authManager = AuthManager()
    }

    var body: some Scene {
        WindowGroup {
            if authManager.user != nil {
                ChatView()
                    .environment(authManager)
            } else {
                LoginView()
                    .environment(authManager)
            }
        }
    }
}
