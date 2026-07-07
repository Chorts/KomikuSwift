import Foundation
import Combine

class LoginService: ObservableObject {

    @Published var user: User?
    @Published var errorMessage: String = ""
    @Published var isLoading: Bool = false

    func login(username: String, password: String) {
        isLoading = true
        errorMessage = ""

        guard let url = URL(string: "https://ubaya.cloud/swift/160423080/komiku/login.php") else { return }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        request.httpBody = "username=\(username)&password=\(password)".data(using: .utf8)

        URLSession.shared.dataTask(with: request) { data, response, error in
            DispatchQueue.main.async {
                self.isLoading = false
            }
            if let data = data {
                do {
                    let decodedUser = try JSONDecoder().decode(User.self, from: data)
                    DispatchQueue.main.async {
                        self.user = decodedUser
                    }
                } catch {
                    DispatchQueue.main.async {
                        self.errorMessage = "Username atau password salah"
                    }
                }
            }
        }.resume()
    }
}
