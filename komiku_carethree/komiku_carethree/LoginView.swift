import SwiftUI

struct LoginView: View {

    @StateObject private var loginService = LoginService()
    @State private var username: String = ""
    @State private var password: String = ""
    @Binding var loggedInUser: User?

    var body: some View {
        VStack(spacing: 16) {
            Text("Komiku")
                .font(.largeTitle)
                .bold()

            TextField("Username", text: $username)
                .textFieldStyle(.roundedBorder)
                .autocapitalization(.none)

            SecureField("Password", text: $password)
                .textFieldStyle(.roundedBorder)

            if !loginService.errorMessage.isEmpty {
                Text(loginService.errorMessage)
                    .foregroundColor(.red)
                    .font(.caption)
            }

            Button("Login") {
                loginService.login(username: username, password: password)
            }
            .disabled(loginService.isLoading)
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .onChange(of: loginService.user) { newUser in
            loggedInUser = newUser
        }
    }
}
