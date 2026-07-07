import Foundation
import Combine

class KomikDetailService: ObservableObject {

    @Published var komikDetail: KomikDetail?

    func fetchKomikDetail(id: String) {
        guard let url = URL(string: "https://ubaya.cloud/swift/160423080/komiku/komik_detail.php?id=\(id)") else { return }

        URLSession.shared.dataTask(with: url) { data, response, error in
            if let data = data {
                do {
                    let decoded = try JSONDecoder().decode(KomikDetail.self, from: data)
                    DispatchQueue.main.async {
                        self.komikDetail = decoded
                    }
                } catch {
                    print(error)
                    print(String(data: data, encoding: .utf8) ?? "")
                }
            }
        }.resume()
    }
}
