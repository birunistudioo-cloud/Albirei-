# AlbiRei Portfolio Website

Website portfolio & komisi untuk AlbiRei (illustrator / Live2D-VTuber artist). File ini adalah versi statis (HTML + JS biasa, tanpa proses build) yang bisa langsung di-push ke GitHub dan di-deploy ke hosting mana pun.

## Isi folder

- `index.html` — seluruh halaman web (markup, style, dan logic JavaScript jadi satu file).
- `assets/` — semua gambar & video portfolio, review, logo, dll yang dipakai halaman ini.

Tidak ada `npm install` atau proses build yang diperlukan — situs ini murni HTML + JavaScript modul yang memuat Preact & htm langsung dari CDN (esm.sh) saat halaman dibuka. Jadi tinggal upload apa adanya.

## Push ke GitHub

Dari dalam folder ini:

```bash
git init
git add .
git commit -m "Initial commit: AlbiRei portfolio website"
git branch -M main
git remote add origin https://github.com/<username-kamu>/<nama-repo>.git
git push -u origin main
```

Ganti `<username-kamu>` dan `<nama-repo>` sesuai repo yang kamu buat di GitHub.

## Deploy

### Opsi A — GitHub Pages (paling simpel, gratis)

1. Push repo ini ke GitHub (lihat langkah di atas).
2. Buka repo di GitHub → **Settings** → **Pages**.
3. Di bagian **Build and deployment**, pilih source **Deploy from a branch**, branch `main`, folder `/ (root)`.
4. Simpan — GitHub akan kasih URL seperti `https://<username>.github.io/<nama-repo>/`.
5. Kalau mau pakai domain sendiri yang sudah dibeli:
   - Buat file `CNAME` (tanpa ekstensi) di root folder ini, isinya cuma nama domainmu, misalnya:
     ```
     albirei.com
     ```
   - Di pengaturan DNS domainmu (di tempat kamu beli domain), tambahkan:
     - Record `A` mengarah ke IP GitHub Pages: `185.199.108.153`, `185.199.109.153`, `185.199.110.153`, `185.199.111.153` (isi semua 4), **atau**
     - Record `CNAME` dari `www` ke `<username>.github.io` kalau mau pakai subdomain `www`.
   - Di GitHub Pages settings, masukkan custom domain-mu, lalu centang **Enforce HTTPS** setelah sertifikatnya aktif (biasanya butuh beberapa menit sampai beberapa jam).

### Opsi B — Vercel / Netlify (auto-deploy tiap push, custom domain lebih gampang)

1. Push repo ke GitHub seperti di atas.
2. Di [vercel.com](https://vercel.com) atau [netlify.com](https://netlify.com), pilih **Import Project** / **Add new site from Git**, hubungkan akun GitHub-mu, pilih repo ini.
3. Karena ini situs statis, tidak perlu isi **Build Command** (kosongkan) dan **Output Directory** cukup `.` (folder root) — Vercel/Netlify biasanya otomatis mendeteksi ini sebagai static site.
4. Deploy. Kamu akan dapat URL gratis (`*.vercel.app` / `*.netlify.app`).
5. Untuk pasang domain sendiri: masuk ke pengaturan **Domains** proyeknya, tambahkan domainmu, lalu ikuti instruksi DNS yang mereka kasih (biasanya tinggal tambah 1 record CNAME/A di DNS domainmu).

## Ukuran repo

Folder `assets/` berisi beberapa video portfolio (sekitar 10-20MB per file) sehingga total ukuran folder ini sekitar 250MB. Ini masih aman untuk GitHub (batas per file 100MB), tapi proses `git push` pertama kali mungkin agak lama tergantung kecepatan internet. Kalau nanti `git push` terasa sangat lambat atau gagal karena ukuran, salah satu opsi adalah pakai [Git LFS](https://git-lfs.com) khusus untuk file di dalam `assets/*.mp4` dan `assets/*.gif` — tapi untuk pemakaian normal (push sekali di awal), cara biasa di atas sudah cukup.

## Catatan penting

- **Form komisi & kalkulator harga** di situs ini masih bekerja seperti sebelumnya: saat klien submit form, detailnya di-copy ke clipboard lalu halaman mengarahkan ke Discord server kamu untuk konfirmasi lanjutan — belum ada backend/database atau payment gateway beneran.
- **PayPal** saat ini cuma dipasang sebagai link manual (paypal.me) di modal Contact, bukan checkout otomatis.
- Semua teks, warna, dan gambar sama persis dengan versi yang ada di Claude Artifacts — ini murni "port" ke format kode biasa, bukan desain ulang.
- Kalau nanti mau ubah teks/harga/dll, semuanya ada di dalam `index.html`, cari lewat Ctrl+F sesuai teks yang mau diganti.
