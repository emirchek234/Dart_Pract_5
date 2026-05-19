import 'package:sqlite3/sqlite3.dart';
import 'package:dart_application_2/domain/game.dart';

class GameRepository {
  final Database db;

  GameRepository(this.db);

  void create(Game game) {
    db.execute(
      'INSERT INTO Games (GameName, Genre, ReleaseYear) VALUES (?, ?, ?)',
      [game.name, game.genre, game.releaseYear],
    );
  }

  List<Game> getAll() {
    final rows = db.select('SELECT * FROM Games');
    return rows.map((row) => Game.fromMap(row)).toList();
  }

  Game? getById(int id) {
    final rows = db.select('SELECT * FROM Games WHERE GameID = ?', [id]);
    if (rows.isEmpty) return null;
    return Game.fromMap(rows.first);
  }

  void update(int id, Game game) {
    db.execute(
      'UPDATE Games SET GameName = ?, Genre = ?, ReleaseYear = ? WHERE GameID = ?',
      [game.name, game.genre, game.releaseYear, id],
    );
  }

  void delete(int id) {
    db.execute('DELETE FROM Games WHERE GameID = ?', [id]);
  }
}