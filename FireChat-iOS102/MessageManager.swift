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

    private let database = Firestore.firestore()

    init(isMocked: Bool = false) {
        if isMocked {
            messages = Message.mockedMessages
        } else {
            getMessages()
        }
    }

    // TODO: Save message

    func getMessages() {
        database.collectionGroup("messages").addSnapshotListener { QuerySnapshot, error in
            
            guard let documents = QuerySnapshot?.documents else {
                print("Error fetching documents: \(String(describing: error))")
                return
            }

            let messages = documents.compactMap { document in
                do {
                    return try document.data(as: Message.self)
                } catch {
                    print("Error decoding document into message: \(error)")
                    return nil
                }
            }

            self.messages = messages.sorted(by: { $0.timestamp < $1.timestamp })
        }
    }

    func sendMessage(text: String, username: String) {
        do {
            let message = Message(id: UUID().uuidString, text: text, timestamp: .now, username: username)
            try database.collection("messages").document().setData(from: message)
        } catch {
            print("Error sending message to Firestore: \(error)")
        }
    }
}
