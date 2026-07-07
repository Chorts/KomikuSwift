import SwiftUI

struct BuatKomikView: View {

    @StateObject private var buatKomikService = BuatKomikService()
    @StateObject private var kategoriService = KategoriService()
    @State private var judul: String = ""
    @State private var poster: String = ""
    @State private var kategoriDipilih: Set<String> = []
    @State private var halamanBaru: String = ""
    @State private var daftarHalaman: [String] = []
    @Environment(\.dismiss) private var dismiss
    let user: User

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                TextField("Judul Komik", text: $judul)
                    .textFieldStyle(.roundedBorder)

                TextField("URL Poster", text: $poster)
                    .textFieldStyle(.roundedBorder)

                if !poster.isEmpty {
                    AsyncImage(url: URL(string: poster)) { image in
                        image.resizable().scaledToFit()
                    } placeholder: {
                        Color.gray
                    }
                    .frame(height: 160)
                    .cornerRadius(8)
                }

                Text("Pilih Kategori")
                    .font(.headline)

                ForEach(kategoriService.kategoriList) { kategori in
                    HStack {
                        Image(systemName: kategoriDipilih.contains(kategori.id) ? "checkmark.square.fill" : "square")
                            .foregroundColor(.blue)
                        Text(kategori.nama)
                    }
                    .onTapGesture {
                        if kategoriDipilih.contains(kategori.id) {
                            kategoriDipilih.remove(kategori.id)
                        } else {
                            kategoriDipilih.insert(kategori.id)
                        }
                    }
                }

                Text("Halaman Komik")
                    .font(.headline)

                HStack {
                    TextField("URL Gambar Halaman", text: $halamanBaru)
                        .textFieldStyle(.roundedBorder)
                    Button("Tambah") {
                        if !halamanBaru.isEmpty {
                            daftarHalaman.append(halamanBaru)
                            halamanBaru = ""
                        }
                    }
                    .buttonStyle(.bordered)
                }

                ForEach(Array(daftarHalaman.enumerated()), id: \.offset) { index, url in
                    HStack {
                        Text("Hal \(index + 1): \(url)")
                            .font(.caption)
                            .lineLimit(1)
                        Spacer()
                        Button {
                            daftarHalaman.remove(at: index)
                        } label: {
                            Image(systemName: "trash")
                                .foregroundColor(.red)
                        }
                    }
                }

                if !buatKomikService.errorMessage.isEmpty {
                    Text(buatKomikService.errorMessage)
                        .foregroundColor(.red)
                        .font(.caption)
                }

                Button("Simpan Komik") {
                    buatKomikService.buatKomik(
                        idUser: user.id,
                        judul: judul,
                        poster: poster,
                        idKategori: Array(kategoriDipilih),
                        halaman: daftarHalaman
                    )
                }
                .buttonStyle(.borderedProminent)
                .frame(maxWidth: .infinity)
                .disabled(judul.isEmpty || poster.isEmpty || daftarHalaman.isEmpty || kategoriDipilih.isEmpty)
            }
            .padding()
        }
        .navigationTitle("Buat Komik")
        .onAppear {
            kategoriService.fetchKategori()
        }
        .onChange(of: buatKomikService.berhasil) { berhasil in
            if berhasil {
                dismiss()
            }
        }
    }
}
