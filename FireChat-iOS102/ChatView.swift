//
//  ChatView.swift
//  FireChat-iOS102
//
//  Created by Jon Toussaint on 10/26/25.
//

import SwiftUI

struct ChatView: View {
    @Environment(AuthManager.self) var authManager

    @State private var messageManager: MessageManager

    init(isMocked: Bool = false) {
        messageManager = MessageManager(isMocked: isMocked)
    }

    var body: some View {
        NavigationStack {
            Text("Welcome to FireChat!")
                .navigationTitle("Chat")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem {
                        Button("Sign out") {
                            authManager.signOut()
                        }
                    }
                }
        }
    }
}

#Preview {
    ChatView(isMocked: true)
        .environment(AuthManager(isMocked: true))
}
