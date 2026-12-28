# Home Manager untuk Ubuntu WSL2

Profil `iqbalsonata` mengelola paket dan konfigurasi pengguna di Ubuntu 24.04
WSL2, Linux x86_64. Entry point adalah `flake.nix`. Jalankan perintah di bawah
dari root repository.

## Struktur

| Lokasi | Tanggung jawab |
| --- | --- |
| `flake.nix`, `flake.lock` | Output `homeConfigurations.iqbalsonata`, input dan revision yang dipin. Home Manager dan Nixvim mengikuti Nixpkgs yang sama. |
| `config/home/home.nix` | Identitas, path home, imports dan `home.stateVersion`. Pertahankan `25.11` saat update dependency biasa. |
| `config/home/packages.nix` | Paket CLI dan development yang tersedia di profil pengguna. |
| `config/home/appearance.nix` | Font, icon theme dan cursor. |
| `config/home/git.nix`, `tmux.nix`, `starship.nix` | Konfigurasi program dan integrasi shell. |
| `config/home/housekeeping.nix` | Timer mingguan untuk garbage collection dan optimasi store. |
| `config/nixvim/default.nix` | Entry point editor, imports dan plugin sederhana. |
| `config/nixvim/config/` | Option editor, diagnostic, clipboard dan keymap umum. |
| `config/nixvim/plugins/` | Konfigurasi plugin, language server, completion dan formatting. |

Home Manager menggabungkan option dari module yang diimpor. Nixvim menghasilkan
`init.lua` dan menyediakan executable beserta dependency editor. Paket global
tetap tersedia untuk command di luar Neovim.

## Menambah paket atau program

Tambahkan nama paket ke daftar `home.packages` di `config/home/packages.nix`.
Contohnya, tambahkan `jq` di dalam `with pkgs; [ ... ]`. Untuk program yang
memiliki module Home Manager, gunakan `programs.<nama>.enable = true` dan
option yang tersedia pada revision terkunci. Jika program memerlukan file baru,
tambahkan path-nya ke `imports` di `config/home/home.nix`.

Untuk plugin editor, gunakan `plugins.<nama>` di `config/nixvim/default.nix`
atau tambahkan module di `config/nixvim/plugins/` dan daftarkan di
`programs.nixvim.imports`. Letakkan shortcut yang khusus untuk satu plugin
bersama konfigurasi plugin tersebut. Periksa mapping aktif lewat `:verbose nmap`.

Nix mengambil file yang diketahui Git saat memakai `.`. Daftarkan file baru
dengan `git add --intent-to-add -- path/ke/module.nix` untuk mengujinya sebelum
staging isi file. Simpan credential di mekanisme autentikasi program terkait.
Source flake dan hasil generasi konfigurasi dapat dibaca melalui Nix store.

## Build dan aktivasi

Host ini memiliki Nix CLI 2.32.4 di profil pengguna dan daemon 2.18.1.
Gunakan daemon untuk build. `NIX_REMOTE=daemon` berlaku hanya pada command
yang diberi prefix tersebut.

```bash
nix --version
nix store info --store daemon
nix flake show --store daemon --no-write-lock-file .
nix flake check --store daemon --no-write-lock-file
nix eval --store daemon --no-write-lock-file --raw '.#homeConfigurations.iqbalsonata.activationPackage.drvPath'
nix build --store daemon --no-write-lock-file --no-link --print-out-paths '.#homeConfigurations.iqbalsonata.activationPackage'
```

`homeConfigurations` merupakan output khusus Home Manager. `nix flake show`
dapat menampilkannya sebagai `unknown`. Gunakan evaluasi dan build
`activationPackage` untuk memeriksa profil secara langsung. Build menghasilkan
generation di Nix store tanpa mengaktifkannya.

Untuk menerapkan konfigurasi secara manual setelah review dan build berhasil,
catat generation saat ini lalu jalankan switch.

```bash
home-manager generations
NIX_REMOTE=daemon home-manager switch --no-write-lock-file --flake '.#iqbalsonata'
```

## Dependency dan update

Root `flake.lock` dilacak Git. Untuk update yang disengaja, pilih input dan
review perubahan lockfile sebelum build. Contoh update Nixvim saja.

```bash
nix flake update --store daemon nixvim
git diff -- flake.lock
```

Periksa kompatibilitas dengan Nixpkgs yang dipin dan ulangi build serta tes
editor.

## Troubleshooting

- **Nix store permission denied**. Periksa `nix store info --store daemon`.
  Jika store otomatis memilih `local`, gunakan `--store daemon` atau prefix
  `NIX_REMOTE=daemon` seperti di atas.
- **Module baru tidak ditemukan**. Periksa `git status --short` dan
  `git ls-files -- path/ke/module.nix`. Pastikan file sudah dikenal Git.
- **Prompt Starship tidak muncul**. Periksa shell login dan startup file.
  Profil menyediakan Starship, sementara shell login dikelola di luar repository.
- **Clipboard Neovim**. Jalankan `:checkhealth vim.provider` dan periksa
  `DISPLAY` serta `WAYLAND_DISPLAY`. Nixvim menyediakan `xclip`. Neovim dapat
  memilih provider Wayland saat WSLg aktif.
- **Shortcut tmux**. Prefix adalah `Ctrl-f`. Tekan `f` setelah prefix untuk
  membuka picker `tms`. `M-h`, `M-t`, `M-n`, dan `M-s` membuka mark 0–3.
  Daftarkan direktori aktif dengan `tms marks set 0` dan lihat daftar dengan
  `tms marks list`. Prefix lalu `r` memuat ulang konfigurasi.
- **Shortcut Neovim**. Leader adalah spasi. `<C-e>` dan `<C-h>` dipakai
  Harpoon. `<leader>pd` membuka Peek Definition dan `<leader>rh` mengecilkan
  split ke kiri. `<leader>j` dan `<leader>k` berpindah antar-diagnostic.
- **Formatting**. Nixd, none-ls dan Conform menggunakan Alejandra untuk Nix.
  Periksa `:ConformInfo` dan `:LspInfo` di buffer terkait. Completion dari
  `cmp_yanky` memakai riwayat dalam memori sesi Neovim.
- **Timer**. Gunakan `systemctl --user status housekeeping-nix.timer` dan
  `journalctl --user -u housekeeping-nix.service` untuk melihat hasil terakhir.

## Rollback

Periksa generation yang masih tersedia dengan `home-manager generations`.
Untuk kembali ke generation sebelumnya, jalankan
`NIX_REMOTE=daemon home-manager switch --rollback`. Untuk memilih generation
tertentu, jalankan script `activate` dari path generation yang ditampilkan.
Rollback generation tidak mengembalikan source Git. Untuk build berikutnya,
gunakan checkout revision yang sesuai beserta lockfile-nya.

Timer housekeeping menjalankan `nix-collect-garbage --delete-older-than 14d`
setiap minggu. Generation lama dapat terhapus. Simpan revision konfigurasi
dan lockfile yang diketahui berhasil agar dapat dibangun kembali.
