# Homestay Setiabudi

Website profil dan katalog kamar untuk **Homestay Setiabudi Bandung**, sebuah homestay syariah yang menyediakan pilihan kamar untuk pasangan maupun rombongan keluarga.

Website dibangun sebagai situs statis menggunakan HTML, CSS, dan JavaScript. Pengunjung dapat melihat informasi homestay, mencari kamar, melihat foto, membuka halaman detail, serta melanjutkan pemesanan melalui WhatsApp.

## Fitur

- Navigasi responsif untuk desktop dan perangkat mobile
- Informasi lokasi, fasilitas, dan area bersama homestay
- Pencarian nama kamar
- Filter kamar untuk kapasitas 2–3 orang dan keluarga 6+
- Pratinjau foto kamar melalui dialog
- Halaman detail untuk delapan pilihan kamar
- Pemesanan langsung melalui WhatsApp
- Form kontak dengan validasi nama, email Gmail, dan nomor telepon
- Peta lokasi Google Maps
- Skema database Supabase untuk data kamar dan permintaan booking

## Pilihan Kamar

| Kamar | Kapasitas | Harga mulai |
| --- | ---: | ---: |
| Deluxe | 2–3 orang | Rp300.000/malam |
| Superior | 2–3 orang | Rp300.000/malam |
| Melati | 2 orang | Rp200.000/malam |
| Anggrek | 2 orang | Rp250.000/malam |
| Lavender | 2–3 orang | Rp250.000/malam |
| Alpukat | 6–8 orang | Rp1.500.000/malam |
| Jeruk | 6 orang | Rp1.000.000/malam |
| Anggur | 6–8 orang | Rp1.500.000/malam |

## Teknologi

- HTML5
- CSS3
- JavaScript
- Feather Icons
- Google Fonts
- Google Maps Embed
- Supabase (opsional untuk skema database)

## Struktur Folder

```text
.
├── css/
│   └── style.css
├── img/
│   ├── room/
│   └── rt-bg.jpeg
├── js/
│   └── script.js
├── supabase/
│   └── schema.sql
├── index.html
├── kamar-duluxe.html
├── kamar-superior.html
├── kamar-melati.html
├── kamar-anggrek.html
├── kamar-lavender.html
├── kamar-alpukat.html
├── kamar-jeruk.html
└── kamar-anggur.html
```

## Menjalankan Secara Lokal

Tidak diperlukan instalasi dependency atau proses build.

### Menggunakan Python

```bash
git clone https://github.com/Fadhillrzq/Homestay-Setiabudi.git
cd Homestay-Setiabudi
python3 -m http.server 8000
```

Buka `http://localhost:8000` di browser.

### Menggunakan VS Code

1. Buka folder proyek di VS Code.
2. Pasang ekstensi **Live Server**.
3. Klik kanan `index.html`.
4. Pilih **Open with Live Server**.

Proyek juga dapat dipublikasikan langsung melalui GitHub Pages karena hanya menggunakan berkas statis.

## Setup Supabase

Berkas `supabase/schema.sql` berisi:

- Tabel `rooms` beserta data delapan kamar
- Tabel `booking_requests`
- Validasi tanggal dan kapasitas tamu
- Row Level Security (RLS)
- Kebijakan akses publik untuk membaca kamar aktif dan mengirim permintaan booking

Langkah setup:

1. Buat proyek baru di [Supabase](https://supabase.com/).
2. Buka **SQL Editor** pada dashboard proyek.
3. Jalankan seluruh isi `supabase/schema.sql`.
4. Pastikan tabel `rooms` berisi delapan kamar.

Saat ini website statis belum terhubung langsung ke Supabase. Untuk mengaktifkannya, tambahkan URL proyek dan publishable/anon key pada konfigurasi frontend.

> Jangan pernah menempatkan `service_role` key atau kredensial rahasia di JavaScript frontend.

## Pemesanan dan Kontak

Pemesanan dilakukan melalui WhatsApp. Nomor yang digunakan adalah `+62 857-1725-2778`.

Form di bagian kontak hanya mengirim pesan terformat ke WhatsApp dan belum menyimpan data ke database atau mengirim email.

## Kontribusi

1. Fork repository ini.
2. Buat branch fitur:

   ```bash
   git checkout -b fitur/nama-fitur
   ```

3. Commit perubahan.
4. Push branch dan buka Pull Request.
