# Cimahi Harga Hemat — paket aplikasi online

Paket ini berisi website PWA, skema database Supabase, fungsi pengambil RSS/Atom yang diizinkan, dan workflow pemeriksaan terjadwal setiap 5 menit.

## 1. Buat database gratis di Supabase
1. Daftar/buat proyek di https://supabase.com/
2. Buka SQL Editor dan jalankan seluruh `supabase/schema.sql`.
3. Di Project Settings → API, salin Project URL dan `anon` public key.
4. Deploy Edge Function `ingest` menggunakan Supabase CLI:
   - `supabase login`
   - `supabase link --project-ref PROJECT_REF`
   - `supabase functions deploy ingest`
5. Pada Edge Function Secrets, atur:
   - `SUPABASE_URL` = Project URL
   - `SUPABASE_SERVICE_ROLE_KEY` = service_role key (RAHASIA, jangan masukkan ke HTML/GitHub)
   - `FEED_SOURCES` = JSON array RSS/Atom yang legal dan dapat diakses, contoh:
```json
[
 {"url":"https://domain-anda.id/feed.xml","category":"barang","label":"Feed barang","location":"Cimahi"},
 {"url":"https://domain-anda.id/kucing.xml","category":"kucing","label":"Feed kucing","location":"Cimahi"}
]
```
Ganti URL contoh dengan sumber nyata yang memang menyediakan feed. Jika belum punya feed, isi `[]`. Jangan masukkan URL yang memerlukan login/cookie.

## 2. Terbitkan website gratis dengan GitHub Pages
1. Buat repository GitHub baru, misalnya `cimahi-harga-hemat`.
2. Upload seluruh isi folder ini ke root repository, termasuk folder `.github`.
3. Edit `index.html`, cari `const CONFIG={url:"GANTI_DENGAN_SUPABASE_URL",key:"GANTI_DENGAN_SUPABASE_ANON_KEY"};` lalu isi URL dan `anon` key dari Supabase.
4. GitHub → repository Settings → Pages → Deploy from a branch → pilih `main` dan `/ (root)` → Save.
5. URL website muncul di halaman Pages, umumnya `https://USERNAME.github.io/cimahi-harga-hemat/`.

## 3. Jadwalkan pemeriksaan setiap 5 menit
1. Repository Settings → Secrets and variables → Actions → New repository secret.
2. Tambahkan `SUPABASE_URL` dan `SUPABASE_ANON_KEY` (nilai dari Supabase).
3. Pastikan GitHub Actions diaktifkan.
4. Buka tab Actions → Refresh public feeds → Run workflow untuk uji awal.
5. Workflow memiliki jadwal cron `*/5 * * * *`. Jadwal 5 menit adalah target, bukan jaminan waktu tepat; GitHub dapat menunda job saat beban tinggi.

## 4. Pasang di HP
- Android Chrome: buka URL website → menu ⋮ → Install app / Tambahkan ke layar utama.
- iPhone Safari: Share → Add to Home Screen.

## Batasan penting
- Facebook Marketplace dan grup tidak menyediakan API publik bebas untuk mengunduh semua postingan. Aplikasi menyediakan pencarian Facebook manual. Feed otomatis hanya mengambil sumber RSS/Atom publik yang diizinkan.
- Feed RSS belum tentu menyediakan foto, harga, tanggal, atau data wilayah. Parser mengambil metadata yang tersedia; verifikasi di sumber aslinya.
- Belum ada notifikasi push ketika aplikasi tertutup. Itu memerlukan layanan push dan konfigurasi tambahan.
- `anon` key boleh berada di frontend dengan RLS yang benar. `service_role` key harus tetap rahasia.
- Data hasil feed dapat dibaca publik. Jangan simpan nomor telepon pribadi atau informasi sensitif.

## Isi paket
- `index.html` — antarmuka website
- `manifest.webmanifest`, `sw.js`, `icon.svg` — PWA
- `supabase/schema.sql` — tabel dan kebijakan baca
- `supabase/functions/ingest/index.ts` — RSS/Atom ingestion
- `.github/workflows/refresh.yml` — pemicu 5 menit
