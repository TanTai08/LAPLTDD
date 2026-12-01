# Flutter Labs

Chín bài tập Flutter độc lập. Mỗi thư mục `lab*` có một `pubspec.yaml` và chạy riêng.

## Chạy trong VS Code

Cài Flutter 3.32.8 và extension Flutter, sau đó mở thư mục lab cần chạy. Ví dụ với Lab 1, từ thư mục gốc:

```sh
cd lab1_amrich
flutter pub get
flutter run -d chrome
flutter build web --no-web-resources-cdn
```

Bản build web nằm trong `build/web` của từng lab.

Lab 9 (Clima) cần khóa OpenWeather hợp lệ để lấy dữ liệu thời tiết. Truyền khóa khi chạy bằng `flutter run -d chrome --dart-define=OPENWEATHER_API_KEY=YOUR_KEY`.

Nguồn bài tập [phuonghoa1201/Cross_platfrom_exercise](https://github.com/phuonghoa1201/Cross_platfrom_exercise), commit `bc8295e`.
