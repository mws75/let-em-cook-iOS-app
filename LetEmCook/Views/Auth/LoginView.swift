import SwiftUI

struct LoginView: View {
    @StateObject private var viewModel = AuthViewModel()
    
    var body: some View {
        VStack(spacing: 32){
            Spacer()
            
            VStack(spacing: 12){
                Image(systemName: "fork.knife.circle.fill")
                    .font(.system(size: 100))
                    .foregroundStyle(Color(.orange))
                Text("Let Em Cook!")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("Meal Prep, and Macro Tracking \n All in one place")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            VStack(spacing: 12){
                if let error = viewModel.errorMessage{
                    Text(error)
                        .font(.caption)
                        .foregroundStyle(.red)
                }
                TextField("Email", text: $viewModel.email)
                    .textContentType(.emailAddress)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                
                SecureField("Password", text: $viewModel.password)
                    .textContentType(.password)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
            }
            .padding(.horizontal, 24)
            
            Button{
                Task { await viewModel.signIn() }
            } label: {
                HStack(spacing: 12){
                    if viewModel.isLoading{
                        ProgressView().tint(.primary)
                    } else {
                        Image(systemName: "arrow.right.circle.fill")
                    }
                    Text("Sign In")
                        .fontWeight(.semibold)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(Color(.systemBackground))
                .foregroundStyle(.primary)
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color(.systemGray3), lineWidth: 1)
                )
            }
            .disabled(viewModel.isLoading)
            .padding(.horizontal, 24)
            
            Spacer().frame(height: 60)
        }
    }
}

#Preview {
    LoginView()
}
