# Tugas Latihan 1 - Flutter Basics

Jawaban dari Tugas Latihan 1 berdasarkan materi Flutter Basics.

---

## 1. Bagaimana cara membuat project Flutter menggunakan terminal/cmd?

Untuk membuat project Flutter menggunakan terminal/cmd, buka terminal lalu ketikkan perintah:

```bash
flutter create project_flutter_pertama
```

Perintah `flutter create` akan secara otomatis membuat folder project beserta seluruh struktur file dan folder yang dibutuhkan oleh Flutter.

---

## 2. Apa aturan dalam memberikan nama project pada Flutter?

Aturan dalam memberikan nama project pada Flutter:

- **Semua huruf kecil** — tidak boleh menggunakan huruf kapital.
- **Bila terdapat lebih dari 1 kata**, dihubungkan dengan karakter **underscore** (`_`).

Contoh yang benar: `project_flutter_pertama`, `aplikasi_cuaca`, `todo_app`.

---

## 3. Apa saja folder yang secara khusus disiapkan oleh Flutter untuk menjalankan aplikasi pada platform tertentu?

Folder-folder platform yang disiapkan oleh Flutter:

| No | Folder      | Platform          |
|----|-------------|-------------------|
| 1  | `android/`  | Android           |
| 2  | `ios/`      | iOS               |
| 3  | `linux/`    | Linux             |
| 4  | `macos/`    | macOS             |
| 5  | `web/`      | Web (Browser)     |
| 6  | `windows/`  | Windows           |

Masing-masing folder berisi konfigurasi dan kode khusus agar aplikasi Flutter dapat dijalankan di platform tersebut.

---

## 4. Apa fungsi dari folder .dart_tools dan .idea?

- **Folder `.dart_tool`**: Berisi konfigurasi dart package yang di-generate oleh Flutter. Folder ini tidak perlu diubah-ubah oleh developer.

- **Folder `.idea`**: Menyimpan beberapa konfigurasi untuk Android Studio. Karena kita menggunakan VS Code sebagai editor, maka folder ini tidak perlu diubah.

Kedua folder ini merupakan folder yang di-generate otomatis dan **tidak perlu dimodifikasi** oleh developer.

---

## 5. Bagaimana cara membuka project Flutter menggunakan Visual Studio Code?

Ada 2 cara membuka project Flutter di VS Code:

**Cara 1 — Melalui Terminal:**
1. Masuk ke folder project terlebih dahulu:
   ```bash
   cd project_flutter_pertama
   ```
2. Kemudian ketik perintah:
   ```bash
   code .
   ```
3. Tekan Enter, maka VS Code akan terbuka dengan project tersebut.

**Cara 2 — Melalui VS Code langsung:**
1. Tekan `Ctrl + Shift + P` (Windows) atau `Command + Shift + P` (Mac).
2. Pilih **Flutter: New Project**.
3. Pilih folder penyimpanan dan beri nama project.
4. Project akan otomatis terbentuk dan dibuka oleh VS Code.

---

## 6. Mengapa kita perlu memastikan Android SDK terinstall untuk menjalankan aplikasi Flutter di sistem operasi Android?

Kita perlu memastikan Android SDK terinstall karena:

- Flutter membutuhkan **Android SDK** untuk mengkompilasi kode Flutter menjadi kode asli (native) Android.
- Kode Flutter yang kita tulis akan **disuntikkan ke dalam folder android** untuk menjadi aplikasi asli Android.
- Tanpa Android SDK, Flutter tidak dapat membangun (build) dan menjalankan aplikasi di emulator atau perangkat Android.
- Perintah `flutter doctor -v` digunakan untuk memverifikasi bahwa semua komponen yang diperlukan, termasuk Android SDK, sudah terinstall dengan benar.

---

## 7. Apa langkah-langkah untuk mengatasi masalah "Android Toolchain error" pada perintah flutter doctor?

Langkah-langkah mengatasi **Android Toolchain error**:

1. **Download dan install Android Studio** dari [developer.android.com/studio](https://developer.android.com/studio).
2. **Buka Android Studio**, klik **More Actions** → pilih **Virtual Device Manager**.
3. **Pilih tipe device** (phone) yang diinginkan.
4. **Pilih System Image** Android, download jika belum ada (pastikan internet lancar).
5. **Buka SDK Manager** → masuk ke tab **SDK Tools** → centang **Android SDK Command-line tools**, lalu download.
6. **Terima lisensi Android** dengan menjalankan perintah:
   ```bash
   flutter doctor --android-licenses
   ```
   Ketik `y` dan Enter sampai selesai.
7. Jalankan kembali `flutter doctor -v` untuk memastikan semua sudah centang hijau.

---

## 8. Bagaimana cara menambahkan Android SDK Command-line tools melalui Android Studio?

Langkah-langkahnya:

1. Buka **Android Studio**.
2. Klik **More Actions**.
3. Pilih **SDK Manager**.
4. Masuk ke tab **SDK Tools**.
5. Centang **Android SDK Command-line tools**.
6. Klik **Apply** / **OK** untuk mulai download dan install.
7. Setelah selesai download, kembali ke terminal dan jalankan `flutter doctor -v` untuk memverifikasi.

---

## 9. Apa fungsi dari file .gitignore dalam struktur folder Flutter?

File `.gitignore` berfungsi untuk:

- Menyimpan **daftar (list) folder atau file** yang **tidak akan ikut masuk** ke dalam git repository ketika kita melakukan push ke repository tersebut.
- Mencegah file-file yang tidak perlu (seperti file build, konfigurasi lokal, dependencies yang sudah di-download) ikut ter-upload ke repository.
- Menjaga repository tetap bersih dan ringan.

Contoh folder/file yang biasanya ada di `.gitignore` Flutter: `build/`, `.dart_tool/`, `.idea/`, `*.iml`.

---

## 10. Mengapa file pubspec.yaml sangat penting dalam pengembangan aplikasi Flutter?

File `pubspec.yaml` sangat penting karena:

- **Mengelola dependensi project** — memungkinkan kita mengkonfigurasi package pihak ketiga ke dalam project, dan semua fiturnya langsung dapat dipakai.
- **Mendaftarkan SDK Flutter** — secara default sudah berisi dependency ke SDK Flutter yang memungkinkan kita menggunakan semua class-class bawaan Flutter.
- **Mengkonfigurasi asset** — tempat mendaftarkan font yang ingin dipakai atau gambar/aset yang ingin di-import.
- **Mendaftarkan package** — tempat menambahkan library dari [pub.dev](https://pub.dev) yang dibuat oleh developer lain.
- File ini adalah file yang **paling sering diubah** untuk urusan konfigurasi project.

---

## 11. Apa yang dimaksud dengan widget dalam konteks Flutter?

**Widget** dalam konteks Flutter adalah:

- **Blok penyusun UI (User Interface)** yang dapat kita lihat di layar.
- Flutter adalah tentang widget — setiap aplikasi yang kita buat hanya merupakan **sekumpulan widget**.
- Widget sering berisi widget lain, membentuk **widget tree** (pohon widget) yang memiliki **root widget** sebagai keseluruhan aplikasi.
- Widget ada yang **visible** (terlihat) seperti `Text`, `Button`, `Image` — memberikan UI dan UX bagi user.
- Widget ada yang **invisible** (tidak terlihat) seperti `ListView`, `Column`, `Row` — berfungsi mengatur susunan/layout widget yang terlihat.

Jadi, apa yang kita lihat di layar adalah **widget yang menampung widget lain**.

---

## 12. Bagaimana pewarisan (inheritance) digunakan dalam pembuatan widget Flutter?

Pewarisan (inheritance) digunakan dalam Flutter dengan cara:

- Membuat class widget kita sendiri lalu **meng-extends class dasar** yang sudah disediakan oleh Flutter, seperti `StatelessWidget` atau `StatefulWidget`.
- Dengan meng-extends, class kita **mendapatkan semua fitur dari class dasar** tersebut dan kita hanya perlu menambahkan fitur baru di dalamnya.
- Menggunakan kata kunci **`extends`** setelah nama class dan sebelum kurung kurawal.

Contoh:
```dart
class MyApp extends StatelessWidget {
  // MyApp mewarisi semua fitur dari StatelessWidget
  @override
  Widget build(BuildContext context) {
    return MaterialApp(...);
  }
}
```

> **Catatan:** Kita hanya dapat memperluas/mewarisi **satu class** dalam satu waktu (single inheritance).

---

## 13. Apa peran widget MaterialApp dalam pembuatan aplikasi Flutter?

Peran widget `MaterialApp`:

- **MaterialApp** adalah widget yang sudah disediakan oleh Flutter melalui class `material.dart`.
- Berfungsi sebagai **widget utama (root widget)** yang membungkus keseluruhan aplikasi.
- Memiliki beberapa **named argument** yang dapat digunakan, seperti:
  - `title` — judul aplikasi
  - `theme` — tema/tampilan aplikasi
  - `home` — widget utama yang akan ditampilkan pertama kali
- `MaterialApp` mengimplementasikan **Material Design** dari Google, memberikan tampilan dan behavior standar untuk aplikasi Android/iOS.

Contoh:
```dart
return MaterialApp(
  title: 'Flutter Demo',
  theme: ThemeData(primarySwatch: Colors.blue),
  home: Scaffold(...),
);
```

---

## 14. Mengapa kita membutuhkan fungsi runApp untuk menjalankan aplikasi Flutter?

Fungsi `runApp()` dibutuhkan karena:

- `runApp()` adalah function yang disediakan oleh Flutter melalui `material.dart` untuk **menjalankan aplikasi Flutter** setelah aplikasi Android atau iOS di-boot.
- Fungsinya adalah **mengambil widget tree** yang kita buat, lalu **menggambarnya ke layar** berdasarkan widget tree tersebut.
- Tanpa `runApp()`, widget tree yang kita buat tidak akan ditampilkan di layar.
- Widget yang dimasukkan ke `runApp()` harus berupa **instance dari class** (menggunakan kurung buka-tutup), bukan hanya tipe data.

Contoh:
```dart
void main() {
  runApp(const MyApp()); // MyApp() adalah instance, bukan tipe data
}
```

---

## 15. Apa kegunaan widget Scaffold dalam struktur aplikasi Flutter?

Widget `Scaffold` berguna untuk:

- Memberikan **struktur layout dasar** untuk tampilan aplikasi yang lebih rapi dan indah.
- Menyediakan beberapa **argument penting**, yaitu:
  - **`appBar`** — tampilan bar di bagian atas layar (judul, tombol navigasi, dll).
  - **`body`** — konten utama yang ingin kita kelola dan tampilkan.
  - Plus argument lainnya seperti `floatingActionButton`, `bottomNavigationBar`, `drawer`, dll.
- Scaffold sudah disediakan oleh Flutter dan mengikuti standar **Material Design**.

---

## 16. Bagaimana cara menambahkan app bar dan body pada widget Scaffold?

Cara menambahkan `appBar` dan `body` pada widget `Scaffold`:

```dart
home: Scaffold(
  appBar: AppBar(
    title: const Text('Coding Flutter'), // Judul di app bar
  ),
  body: const Text('Belajar Coding Flutter bersama Teknik Informatika'),
  // body berisi konten utama
),
```

- **`appBar`** menggunakan widget `AppBar()` yang memiliki argument `title` untuk menampilkan judul di bagian atas layar.
- **`body`** dapat diisi dengan widget apapun seperti `Text`, `Column`, `ListView`, dll. yang menjadi konten utama aplikasi.

---

## 17. Apa perbedaan antara Stateless Widget dan Stateful Widget?

| Aspek | Stateless Widget | Stateful Widget |
|-------|-----------------|-----------------|
| **State** | Tidak memiliki state internal | Memiliki state internal |
| **Perubahan UI** | Ditentukan oleh inputan dari widget lain (parent) | Dapat berubah dari inputan maupun dari internal state sendiri |
| **Re-render** | Hanya re-render ketika inputan berubah | Dapat re-render sendiri dengan memanggil `setState()` |
| **Contoh penggunaan** | Menampilkan teks statis, label, ikon | Counter, form input, jam/waktu yang berubah |
| **Extends** | `StatelessWidget` | `StatefulWidget` |
| **Method utama** | `build()` | `createState()` → `build()` |

**Intinya:**
- **Stateless** = UI-nya tetap, hanya berubah jika inputan dari luar berubah.
- **Stateful** = UI-nya bisa berubah sendiri karena memiliki state internal yang bisa di-update dengan `setState()`.

---

## 18. Mengapa Stateful Widget disebut memiliki state internal?

Stateful Widget disebut memiliki **state internal** karena:

- Class yang meng-extends `StatefulWidget` dapat memiliki **variabel/data yang tersimpan di dalam dirinya sendiri** (internal state).
- State internal ini **dapat diubah** tanpa harus menunggu perubahan dari widget tree di atasnya (parent widget).
- Dengan memanggil **`setState()`**, widget `build` akan **di-run ulang** dengan state yang baru, sehingga menghasilkan tampilan baru tanpa menunggu perubahan dari luar.
- Render UI-nya **tidak hanya bergantung dari inputan widget lain**, tetapi juga dari perubahan state di dalam dirinya sendiri.

Contoh: variabel `time` pada class `_ChangeTimeWidgetState` yang nilainya berubah setiap klik tombol "Perbarui Waktu".

---

## 19. Berikan contoh penggunaan Stateless Widget dalam pembuatan aplikasi Flutter.

```dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: Scaffold(
          appBar: AppBar(
            title: const Text('Coding Flutter'),
          ),
          body: const ShowTextWidget(
              text: 'Belajar Coding Flutter bersama Teknik Informatika UNISNU'),
        ));
  }
}

class ShowTextWidget extends StatelessWidget {
  final String text;
  const ShowTextWidget({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(text);
  }
}
```

**Penjelasan:**
- `ShowTextWidget` adalah contoh **StatelessWidget** yang menerima inputan berupa `text` (String).
- Widget ini **tidak memiliki state sendiri** — UI-nya hanya bergantung pada inputan `text` yang diberikan dari widget parent.
- Ketika `text` berubah dari parent, maka tampilannya pun berubah. Tapi widget ini sendiri tidak bisa mengubah tampilannya.

---

## 20. Berikan contoh penggunaan Stateful Widget dalam pembuatan aplikasi Flutter beserta alasan penggunaannya.

```dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: Scaffold(
          appBar: AppBar(
            title: const Text('Coding Flutter'),
          ),
          body: const ChangeTimeWidget(),
        ));
  }
}

class ChangeTimeWidget extends StatefulWidget {
  const ChangeTimeWidget({super.key});

  @override
  State<ChangeTimeWidget> createState() => _ChangeTimeWidgetState();
}

class _ChangeTimeWidgetState extends State<ChangeTimeWidget> {
  DateTime time = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Jam Sekarang: $time'),
        ElevatedButton(
          onPressed: () {
            setState(() {
              time = DateTime.now();
            });
          },
          child: const Text('Perbarui Waktu'),
        ),
      ],
    );
  }
}
```

**Alasan penggunaan StatefulWidget:**

1. **Membutuhkan data yang berubah** — variabel `time` menyimpan waktu yang perlu diperbarui setiap kali tombol ditekan.
2. **Interaksi user** — ketika user menekan tombol "Perbarui Waktu", state `time` harus diubah dan UI harus diperbarui.
3. **`setState()` diperlukan** — tanpa `setState()`, perubahan variabel `time` tidak akan terrefleksi di layar. Dengan `setState()`, Flutter tahu bahwa perlu me-rebuild widget dan menampilkan data terbaru.
4. **Perubahan terjadi dari dalam widget** — widget ini mengubah datanya sendiri (internal state), bukan menunggu perubahan dari parent widget.

---

> **Kesimpulan:** Stateless Widget cocok untuk tampilan statis yang bergantung pada inputan luar, sedangkan Stateful Widget cocok untuk tampilan dinamis yang membutuhkan perubahan data dari dalam widget itu sendiri.
