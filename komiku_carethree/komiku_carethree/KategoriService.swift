import Foundation
import Combine

class KategoriService: ObservableObject {

    @Published var kategoriList: [Kategori] = []

    func fetchKategori() {
        guard let url = URL(string: "https://ubaya.cloud/swift/160423080/komiku/kategori.php") else { return }

        URLSession.shared.dataTask(with: url) { data, response, error in
            if let data = data {
                do {
                    let decoded = try JSONDecoder().decode([Kategori].self, from: data)
                    DispatchQueue.main.async {
                        self.kategoriList = decoded
                    }
                } catch {
                    print(error)
                }
            }
        }.resume()
    }
}
