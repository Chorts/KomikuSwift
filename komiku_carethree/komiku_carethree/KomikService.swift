import Foundation
import Combine

class KomikService: ObservableObject {

    @Published var komikList: [Komik] = []

    func fetchKomik(idKategori: String) {
        guard let url = URL(string: "https://ubaya.cloud/swift/160423080/komiku/komik.php?id_kategori=\(idKategori)") else { return }

        URLSession.shared.dataTask(with: url) { data, response, error in
            if let data = data {
                do {
                    let decoded = try JSONDecoder().decode([Komik].self, from: data)
                    DispatchQueue.main.async {
                        self.komikList = decoded
                    }
                } catch {
                    print(error)
                }
            }
        }.resume()
    }
}
