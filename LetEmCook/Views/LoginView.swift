//
//  LoginView.swift
//  LetEmCook
//
//  Created by Michael Spencer on 5/4/26.
//
import SwiftUI
import Foundation

struct LoginView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var errorMessage: String? = nil
    
    var body: some View {
        ZStack{
            
            Color.orange.opacity(0.1).ignoresSafeArea(edges: .all)
            VStack(spacing: 32){
                Spacer()
                VStack(spacing: 12){
                    Image(systemName: "fork.knife.circle")
                        .font(.system(size: 64))
                    
                    Text("Let Em Cook!")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("Plan your meals, \n Track you macros, \n & enjoy cooking")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }
                
                VStack(spacing: 12){
                    if let errorMessage{
                        Text(errorMessage)
                            .font(.caption)
                            .foregroundStyle(.red)
                    }
                    
                    StyleField{TextField("Email", text: $email)}
                    StyleField{SecureField("Password", text: $password)}
                }
                .padding(.horizontal, 24)
                
                
                Button{
                    if email.isEmpty || password.isEmpty{
                        errorMessage = "Enter both email and Password."
                    } else {
                        errorMessage = nil
                    }
                } label: {
                    HStack(spacing: 12){
                        Image(systemName: "globe")
                        Text("Sign in with Google")
                            .fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color(.systemBackground))
                    .foregroundStyle(.primary)
                    .cornerRadius(12)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12).stroke(Color(.systemGray3), lineWidth: 1)
                    )
                }
                .padding(.horizontal, 24)
                Spacer()
            }
        }
    }
}

#Preview { LoginView() }

private struct  StyleField<Content: View>: View {
    let content: Content
    
    init(@ViewBuilder content: () -> Content){
        self.content = content()
    }
    
    var body: some View{
        content
            .padding()
            .background(Color(.systemBackground))
            .cornerRadius(8)
    }
}
