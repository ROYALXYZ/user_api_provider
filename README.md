# user_api_provider

Praktikum Pemrograman Mobile Pertemuan 9 — REST API & Provider (Bagian 1).

## Fitur

- Mengambil daftar user dari `https://jsonplaceholder.typicode.com/users` memakai
  package `http`.
- Model `User`, `Address`, `Geo`, `Company`, dan `Post` dengan `json_serializable`.
- State management `provider` (`ChangeNotifier`, `context.select`, `context.read`).
- Loading, error, empty, dan success state yang terpusat di provider.
- Pencarian user berdasarkan nama atau email.
- Bottom sheet detail ringkas dan halaman `UserDetailScreen`.
- Daftar postingan dari endpoint `/posts`.
- Caching sederhana pada `UserProvider` + tombol Force Refresh.
- Pull-to-refresh pada daftar user dan postingan.

## Menjalankan

```bash
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter run -d chrome
```

## Pemeriksaan

```bash
flutter analyze
flutter test
```
