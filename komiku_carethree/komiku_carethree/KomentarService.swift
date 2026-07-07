import Foundation
import Combine

class KomentarService: ObservableObject {

    @Published var berhasil: Bool = false

    func kirimKomentar(idKomik: String, idUser: String, isi: String, rating: Int) {
        guard let url = URL(string: "https://ubaya.cloud/swift/160423080/komiku/komentar_add.php") else { return }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        request.httpBody = "id_komik=\(idKomik)&id_user=\(idUser)&isi=\(isi)&rating=\(rating)".data(using: .utf8)

        URLSession.shared.dataTask(with: request) { data, response, error in
            if let data = data {
                do {
                    let result = try JSONDecoder().decode(SimpleResponse.self, from: data)
                    DispatchQueue.main.async {
                        self.berhasil = result.success
                    }
                } catch {
                    print(error)
                }
            }
        }.resume()
    }
}

struct SimpleResponse: Codable {
    let success: Bool
}
