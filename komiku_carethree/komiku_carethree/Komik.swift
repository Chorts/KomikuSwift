import Foundation

struct Komik: Codable, Identifiable {
    let id: String
    let judul: String
    let poster: String
    let idUser: String
    let usernameUser: String
    let rating: String
    let jumlahKomentar: String
    let jumlahView: String
    let kategori: [Kategori]
}

struct HalamanKomik: Codable, Identifiable {
    let id: String
    let urlGambar: String
    let urutan: String
}

struct Komentar: Codable, Identifiable {
    let id: String
    let isi: String
    let idUser: String
    let usernameUser: String
    let tanggal: String
}

struct KomikDetail: Codable, Identifiable {
    let id: String
    let judul: String
    let poster: String
    let idUser: String
    let usernameUser: String
    let rating: String
    let jumlahKomentar: String
    let jumlahView: String
    let kategori: [Kategori]
    let halaman: [HalamanKomik]
    let komentar: [Komentar]
}
