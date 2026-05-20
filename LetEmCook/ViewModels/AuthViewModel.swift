//
//  AuthViewModel.swift
//  LetEmCook
//
//  Created by Michael Spencer on 5/8/26.
//

import Foundation
import SwiftUI
import Combine

@MainActor
final class AuthViewModel : ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var errorMessage: String? = nil
    @Published var isLoading: Bool = false
    var isEmailValid: Bool {
        email.contains("@") && email.contains(".")
    }
    var isValidPassword: Bool {
        password.count >= 8
    }
    
    var canSubmit: Bool {
        isEmailValid && isValidPassword && !isLoading
    }
    
    func signIn() async {
        
        guard isEmailValid else {
            errorMessage = "Please enter a valid email."
            return
        }
        
        guard isValidPassword else {
            errorMessage = "Password must be at least 8 characters."
            return
        }
        
        errorMessage = nil
        isLoading = true
        defer {isLoading = false}
        
        // Simulate network for now
        
        try? await Task.sleep(for: .seconds(1))
        
        // Lesson 8 replaces with real call
        errorMessage = "Sign-In not implemented Yet."
    }
    
    func reset(){
        email = ""
        password = ""
        errorMessage = nil
        isLoading = false
    }
}
