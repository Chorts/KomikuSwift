import SwiftUI

struct KategoriView: View {

    @StateObject private var kategoriService = KategoriService()
    let user: User

    var body: some View {
        NavigationStack {
            List(kategoriService.kategoriList) { kategori in
                NavigationLink {
                    DaftarKomikView(kategori: kategori, user: user)
                } label: {
                    Text(kategori.nama)
                        .font(.headline)
                }
            }
            .navigationTitle("Kategori")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink {
                        CariKomikView(user: user)
                    } label: {
                        Image(systemName: "magnifyingglass")
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink {
                        BuatKomikView(user: user)
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .onAppear {
                kategoriService.fetchKategori()
            }
        }
    }
}
