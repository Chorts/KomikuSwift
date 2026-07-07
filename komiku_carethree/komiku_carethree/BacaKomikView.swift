import SwiftUI

struct BacaKomikView: View {

    @StateObject private var detailService = KomikDetailService()
    @StateObject private var komentarService = KomentarService()
    @State private var isiKomentar: String = ""
    @State private var ratingDipilih: Int = 5
    let komik: Komik
    let user: User

    var body: some View {
        ScrollView {
            if let detail = detailService.komikDetail {
                VStack(alignment: .leading, spacing: 12) {
                    ForEach(detail.halaman) { halaman in
                        AsyncImage(url: URL(string: halaman.urlGambar)) { image in
                            image
                                .resizable()
                                .scaledToFit()
                        } placeholder: {
                            ProgressView()
                                .frame(maxWidth: .infinity)
                                .frame(height: 200)
                        }
                    }

                    Divider()

                    VStack(alignment: .leading, spacing: 4) {
                        Text("Komentar & Rating")
                            .font(.headline)

                        HStack {
                            ForEach(1...5, id: \.self) { bintang in
                                Image(systemName: bintang <= ratingDipilih ? "star.fill" : "star")
                                    .foregroundColor(.yellow)
                                    .onTapGesture {
                                        ratingDipilih = bintang
                                    }
                            }
                        }

                        TextField("Tulis komentar...", text: $isiKomentar)
                            .textFieldStyle(.roundedBorder)

                        Button("Kirim") {
                            komentarService.kirimKomentar(
                                idKomik: detail.id,
                                idUser: user.id,
                                isi: isiKomentar,
                                rating: ratingDipilih
                            )
                            isiKomentar = ""
                            detailService.fetchKomikDetail(id: detail.id)
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .padding(.horizontal)

                    Divider()

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Semua Komentar (\(detail.jumlahKomentar))")
                            .font(.headline)
                            .padding(.horizontal)

                        ForEach(detail.komentar) { komentar in
                            VStack(alignment: .leading, spacing: 2) {
                                Text(komentar.usernameUser)
                                    .bold()
                                Text(komentar.isi)
                                Text(komentar.tanggal)
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            .padding(.horizontal)
                        }
                    }
                }
            } else {
                ProgressView()
                    .frame(maxWidth: .infinity, minHeight: 200)
            }
        }
        .navigationTitle(komik.judul)
        .onAppear {
            detailService.fetchKomikDetail(id: komik.id)
        }
    }
}
