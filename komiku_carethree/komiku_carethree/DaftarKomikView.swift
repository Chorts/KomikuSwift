import SwiftUI

struct DaftarKomikView: View {

    @StateObject private var komikService = KomikService()
    let kategori: Kategori
    let user: User

    var body: some View {
        List(komikService.komikList) { komik in
            NavigationLink {
                BacaKomikView(komik: komik, user: user)
            } label: {
                VStack(alignment: .leading, spacing: 6) {
                    AsyncImage(url: URL(string: komik.poster)) { image in
                        image.resizable()
                    } placeholder: {
                        Color.gray
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 180)
                    .cornerRadius(8)

                    Text(komik.judul)
                        .font(.headline)
                    
                    Text("by " + komik.usernameUser)
                        .font(.default)

                    HStack {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                        Text(komik.rating)
                        Spacer()
                        Image(systemName: "bubble.left")
                        Text(komik.jumlahKomentar)
                        Image(systemName: "eye")
                        Text(komik.jumlahView)
                    }
                    .font(.caption)
                }
            }
        }
        .navigationTitle(kategori.nama)
        .onAppear {
            komikService.fetchKomik(idKategori: kategori.id)
        }
    }
}
