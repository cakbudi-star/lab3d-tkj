# Simulasi LAB 3D TKJ

Web lab virtual TKJ untuk dipasang sebagai menu **Simulasi LAB** di cakbudi.my.id.
Fitur: model 3D router/switch/server yang bisa diseret dan exploded view,
materi MTCNA/CCNA/LPIC-1/UKK, simulasi CLI MikroTik & Cisco,
troubleshooting, kuis UKK 10 soal, sertifikat berkode + verifikasi,
login Supabase (mode demo lokal bila config kosong).

## File
- `index.html` — web utama (satu file)
- `config.js` — isi URL + anon key Supabase akun baru
- `supabase-schema.sql` — tabel nilai & sertifikat + keamanan RLS
- `vercel.json` — konfigurasi Vercel

## Langkah pasang (akun baru, biar tidak tercampur/penuh)

### 1. Supabase (akun baru)
1. Buat project baru, misalnya `lab3d-tkj`. Simpan password database-nya sendiri, jangan kirim ke chat.
2. SQL Editor > New query > paste isi `supabase-schema.sql` > Run. (Tab query baru, jangan ditumpuk.)
3. Project Settings > API: salin **Project URL** dan **anon public key**.
4. Authentication > Providers > Email: aktif. Untuk kelas, matikan "Confirm email"
   bila siswa tidak bisa membuka email verifikasi.
5. Isi `config.js`:
   ```js
   window.LAB_CONFIG = {
     supabaseUrl: "https://xxxx.supabase.co",
     supabaseAnonKey: "eyJ...."
   };
   ```
   Anon key memang untuk publik dan aman selama RLS aktif.
   JANGAN pernah memakai `service_role` key di web.

### 2. GitHub (akun baru)
1. Buat repository baru, misalnya `lab3d-tkj` (public/private bebas).
2. Upload isi folder ini: `index.html`, `config.js`, `vercel.json`,
   `supabase-schema.sql`, `README.md`, `.gitignore`.
   Upload file-nya, bukan ZIP-nya.

### 3. Vercel (akun baru)
1. Add New > Project > Import repository `lab3d-tkj`.
2. Framework Preset: **Other**. Build Command kosong, Output Directory kosong.
3. Deploy. Buka URL `*.vercel.app` dan tes: putar 3D, kuis, daftar/masuk.

### 4. Domain cakbudi.my.id
Paling aman pakai subdomain, supaya web utama tidak terganggu:
1. Vercel project > Settings > Domains > tambah `lab.cakbudi.my.id`.
2. Di DNS cakbudi.my.id tambah record sesuai petunjuk Vercel
   (umumnya CNAME `lab` -> `cname.vercel-dns.com`).
   Jangan ubah record MX/TXT email yang sudah ada.
3. Di web cakbudi.my.id tambah menu **Simulasi LAB** yang membuka
   `https://lab.cakbudi.my.id`.

## Catatan kuota gratis
- Vercel Hobby + Supabase Free cukup untuk kelas. Pantau kuota di dashboard
  masing-masing; akun khusus lab membuat kuota tidak tercampur web lain.
- Model 3D dibuat prosedural (Three.js), jadi tidak ada file model besar.
- Nilai & sertifikat tersimpan di Supabase setelah login; tanpa login,
  tersimpan di browser perangkat itu saja.
