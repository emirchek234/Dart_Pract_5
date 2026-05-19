import 'package:dart_application_2/domain/Identify.dart';
import 'package:dart_application_2/domain/validation.dart';

// 2. Игры
class Game implements Identify {
  @override final String id;
  final String name;
  final String? genre;
  final int? releaseYear;

  Game({required this.id, required this.name, this.genre, this.releaseYear});

  Map<String, dynamic> toMap() => {
    "GameID": id,
    "GameName": name,
    "Genre": genre,
    "ReleaseYear": releaseYear,
  };

  factory Game.fromMap(Map<String, dynamic> map) {
    return Game(
      id: map["GameID"]?.toString() ?? '',
      name: map["GameName"] ?? '',
      genre: map["Genre"],
      releaseYear: _toInt(map["ReleaseYear"]),
    );
  }
}

int _toInt(Object? v) {
  if (v == null) return 0;
  if (v is int) return v;
  if (v is num) return v.toInt();
  if (v is String) return int.tryParse(v) ?? 0;
  throw FormatException("Ожидаем число", v);
}