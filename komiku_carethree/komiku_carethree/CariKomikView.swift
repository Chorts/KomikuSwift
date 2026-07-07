import SwiftUI

struct CariKomikView: View {

    @StateObject private var cariService = CariKomikService()
    @State private var keyword: String = ""
    let user: User

    var body: some View {
        VStack {
            HStack {
                TextField("Cari judul komik...", text: $keyword)
                    .textFieldStyle(.roundedBorder)
                Button("Cari") {
                    cariService.cariKomik(judul: keyword)
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()

            List(cariService.hasilCari) { komik in
                NavigationLink {
                    BacaKomikView(komik: komik, user: user)
                } label: {
                    HStack(spacing: 12) {
                        AsyncImage(url: URL(string: komik.poster)) { image in
                            image.resizable()
                        } placeholder: {
                            Color.gray
                        }
                        .frame(width: 60, height: 80)
                        .cornerRadius(6)

                        VStack(alignment: .leading) {
                            Text(komik.judul)
                                .font(.headline)
                            HStack {
                                Image(systemName: "star.fill")
                                    .foregroundColor(.yellow)
                                Text(komik.rating)
                            }
                            .font(.caption)
                        }
                    }
                }
            }
        }
        .navigationTitle("Cari Komik")
    }
}
