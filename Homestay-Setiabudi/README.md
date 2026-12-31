# Homestay-Setiabudi
Website ini di buat

## Database Supabase

Skema database dan data awal delapan kamar ada di `supabase/schema.sql`.

1. Buat proyek di Supabase.
2. Buka **SQL Editor** pada dashboard proyek.
3. Salin dan jalankan seluruh isi `supabase/schema.sql`.
4. Pastikan tabel `rooms` berisi delapan kamar. Tabel `booking_requests` menyimpan permintaan booking dengan status awal `pending`.

Row Level Security diaktifkan: pengunjung dapat membaca kamar aktif dan mengirim permintaan booking, tetapi tidak dapat membaca data pribadi booking. Permintaan harus dikonfirmasi secara manual; skema ini belum memblokir bentrok tanggal atau membuat reservasi otomatis.

Website statis belum tersambung ke proyek Supabase. Koneksi memerlukan URL proyek dan publishable/anon key Supabase; jangan pernah menaruh `service_role` key di kode frontend.