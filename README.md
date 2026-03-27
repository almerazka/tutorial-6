# Tutorial 4 & 6 — Game Development 2025/2026 Genap

---

## Tutorial 4 — Eksplorasi Mekanika Pergerakan Karakter

### Fitur yang Diimplementasikan

Pada latihan mandiri ini, saya mengembangkan **Level 2** dengan berbagai fitur tambahan:

- Tilemap bertema *grass* yang berbeda dari Level 1 untuk variasi visual
- *Spawner* baru yang menghasilkan *fireball* yang berjatuhan secara periodik
- *Enemy slime* yang bergerak horizontal dan dapat dikalahkan dengan cara diinjak
- Jurang sebagai rintangan tambahan yang memaksa pemain melompat dengan hati-hati
- *Parallax background* agar tampilan terasa lebih hidup dan tidak statis
- Tombol *Retry* pada LoseScreen agar pemain dapat langsung mencoba ulang

### Penjelasan Mekanik

**Level 2** menggunakan scene baru `Level2.tscn` dengan tilemap bertema *grass*, memberikan variasi visual dibanding Level 1. Layout level dirancang dengan platform dan jurang sehingga pemain perlu melakukan lompatan yang lebih cermat.

*Spawner* pada level ini secara periodik menghasilkan *fireball* dari atas sebagai pengganti objek ikan di Level 1. Selain itu, *enemy slime* bergerak horizontal di atas platform dan dapat dikalahkan ketika pemain menginjaknya dari atas.

Untuk visual, *Parallax2D* digunakan pada background sehingga bergerak lebih lambat dari *foreground*, menciptakan efek kedalaman. Tombol *Retry* pada LoseScreen juga ditambahkan agar pemain tidak perlu me-*restart* game secara manual.

---

## Tutorial 6 — Menu dan In-Game GUI

### Fitur yang Diimplementasikan

#### Main Menu
- **New Game**, memulai permainan dari Level 1
- **Stage Select**, memilih level yang ingin dimainkan
- **Exit**, keluar dari game tanpa perlu menutup window secara manual
- Background dekoratif agar tampilan terasa seperti game sungguhan

#### In-Game HUD (CanvasLayer)
- **Life Counter**, menampilkan jumlah nyawa pemain secara real-time
- Ketika pemain jatuh ke jurang atau terkena benda jatuh, nyawa berkurang dan posisi pemain direset ke titik awal (*spawn position*)

#### Pause Menu (Escape)
Pemain dapat menekan **Escape** kapan saja untuk membuka pause menu. Sistem ini menggunakan `get_tree().paused` sehingga game berhenti sementara tanpa mereset state apapun. Pause menu berjalan di atas **CanvasLayer** agar tetap aktif saat game di-pause, dan berisi:
- **Continue**, melanjutkan permainan dari titik yang sama
- **Restart**, mengulang level dari awal (nyawa direset ke 3)
- **Go to Main Menu**, kembali ke main menu kapan saja

#### Transisi Antar Level
Setiap kemenangan di Level 1 menampilkan overlay yang berisi pilihan:
- **Next Level**, lanjut ke Level 2
- **Main Menu**, kembali ke menu utama

Pada Level 2 (level terakhir), overlay hanya menampilkan pilihan kembali ke Main Menu.