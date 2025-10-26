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

    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
