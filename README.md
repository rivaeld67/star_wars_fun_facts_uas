# Star Wars Fun Facts (UAS Pemrograman Mobile)

Aplikasi Flutter yang menampilkan fun fact Star Wars dari data planet dan tokoh di SW API. Versi UAS ini melanjutkan aplikasi UTS dengan satu halaman baru: **Penduduk Planet**.

## Deskripsi singkat

Aplikasi mengambil data planet dari `https://sw.simplr.sh/api/planets/all.json`, mengolahnya menjadi rekor dan fun fact, lalu menampilkannya dalam tiga tab. Pada UAS, aplikasi juga mengambil data tokoh dari `https://sw.simplr.sh/api/people/{id}.json` untuk halaman penduduk planet.

## Fitur utama (dari UTS)

- **Fun Fact Acak**: kartu fakta dan tombol pengacak.
- **Rekor Galaksi**: 10 rekor hasil olahan data planet (terbesar, terkecil, terpadat, dan lainnya).
- **Daftar Planet**: 59 planet dengan kolom pencarian.
- **Detail Planet**: sepuluh atribut tiap planet.
- **Bonus**: kartu teks lokal tentang lightsaber dan kyber crystal.

## Fitur dan halaman baru UAS

**Halaman Penduduk Planet** (`lib/pages/resident_page.dart`)

- Menampilkan daftar tokoh dari planet yang dipilih: nama, tinggi, massa, jenis kelamin, tahun lahir, warna rambut, kulit, dan mata, serta jumlah film, pesawat, dan kendaraan.
- Menampilkan ringkasan: jumlah tokoh, tokoh tertinggi, tokoh terberat, dan rata-rata tinggi.
- Mengambil semua tokoh sekaligus dengan `Future.wait`.
- Menangani tiga kondisi dengan `FutureBuilder`: Loading, Success, dan Error (dengan tombol Coba Lagi).

**Tiga jalur navigasi menuju halaman baru**

1. Halaman Detail Planet: tombol **Lihat Penduduk**.
2. Tab Fun Fact: tombol **Lihat Penduduk** di bawah kartu fakta acak, bila planet pada fakta itu punya tokoh.
3. Tab Fun Fact: rekor **Kampung Halaman Tokoh**.

## Teknologi dan package

- Flutter dan Dart (Material 3)
- [`http`](https://pub.dev/packages/http) untuk permintaan ke API
- SW API: `https://sw.simplr.sh`

## Struktur folder `lib/`

| Folder | Isi |
|---|---|
| `models/` | `planet.dart`, `person.dart` (baru) |
| `services/` | `planet_service.dart`, `person_service.dart` (baru), `fun_fact_generator.dart` |
| `pages/` | `home_page.dart`, `fun_fact_tab.dart`, `planet_list_tab.dart`, `planet_detail_page.dart`, `bonus_tab.dart`, `resident_page.dart` (baru) |
| `utils/` | `format.dart` |

## Cara menjalankan

1. Pasang Flutter SDK dan pastikan `flutter doctor` tidak menunjukkan masalah pada platform target.
2. Unduh atau clone repositori ini, lalu buka foldernya di terminal.
3. Jalankan:

```bash
flutter pub get
flutter devices
flutter run -d windows
```

Ganti `windows` dengan ID perangkat Android bila memakai emulator atau HP.

**Catatan:** versi web di Chrome gagal memuat data (`Failed to fetch`), diduga karena pembatasan CORS pada browser. Gunakan target Windows atau Android.
