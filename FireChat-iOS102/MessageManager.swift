//
//  MessageManager.swift
//  FireChat-iOS102
//
//  Created by Jon Toussaint on 10/26/25.
//

import Foundation
import FirebaseFirestore

@Observable
class MessageManager {
    var messages: [Message] = []

    init(isMocked: Bool = false) {
        if isMocked {
            messages = Message.mockedMessages
        } else {
            // TODO: Fetch messages from Firestore
        }
    }

    // TODO: Save message

    // TODO: Get messages
}
