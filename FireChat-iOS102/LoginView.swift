//
//  LoginView.swift
//  FireChat-iOS102
//
//  Created by Jon Toussaint on 10/26/25.
//

import SwiftUI

struct LoginView: View {
    @State private var email = ""
    @State private var password = ""

    var body: some View {
        VStack {
            Text("Welcome!")
                .font(.largeTitle)
            
            // Email + password fields
            VStack {
                TextField("Email", text: $email)
                SecureField("Password", text: $password)
            }
            .textFieldStyle(.roundedBorder)
            .textInputAutocapitalization(.never)
            .padding(40)
            
            // Sign up + Login buttons
            HStack {
                Button("Sign Up") {
                    print("Sign up user: \(email), \(password)")
                    // TODO: Sign up user
                    
                }
                .buttonStyle(.borderedProminent)
                
                Button("Login") {
                    print("Login user: \(email), \(password)")
                    // TODO: Login user
                    
                }
                .buttonStyle(.bordered)
            }
        }
    }
}

#Preview {
    LoginView()
}
