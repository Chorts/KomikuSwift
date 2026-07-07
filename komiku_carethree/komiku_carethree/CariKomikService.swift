import Foundation
import Combine

class CariKomikService: ObservableObject {

    @Published var hasilCari: [Komik] = []

    func cariKomik(judul: String) {
        let judulEncoded = judul.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? judul
        guard let url = URL(string: "https://ubaya.cloud/swift/160423080/komiku/cari.php?judul=\(judulEncoded)") else { return }

        URLSession.shared.dataTask(with: url) { data, response, error in
            if let data = data {
                do {
                    let decoded = try JSONDecoder().decode([Komik].self, from: data)
                    DispatchQueue.main.async {
                        self.hasilCari = decoded
                    }
                } catch {
                    print(error)
                }
            }
        }.resume()
    }
}
