import Foundation
import Combine

class BuatKomikService: ObservableObject {

    @Published var berhasil: Bool = false
    @Published var errorMessage: String = ""

    func buatKomik(idUser: String, judul: String, poster: String, idKategori: [String], halaman: [String]) {
        guard let url = URL(string: "https://ubaya.cloud/swift/160423080/komiku/buat_komik.php") else { return }

        let kategoriString = idKategori.joined(separator: ",")
        let halamanString = halaman.joined(separator: ",")

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        request.httpBody = "id_user=\(idUser)&judul=\(judul)&poster=\(poster)&id_kategori=\(kategoriString)&halaman=\(halamanString)".data(using: .utf8)

        URLSession.shared.dataTask(with: request) { data, response, error in
            if let data = data {
                do {
                    let result = try JSONDecoder().decode(SimpleResponse.self, from: data)
                    DispatchQueue.main.async {
                        self.berhasil = result.success
                    }
                } catch {
                    DispatchQueue.main.async {
                        self.errorMessage = "Gagal membuat komik"
                    }
                    print(error)
                }
            }
        }.resume()
    }
}
