import 'package:sqlite3/sqlite3.dart';
import 'package:dart_application_2/domain/admin.dart';

class AdministratorRepository {
  final Database db;

  AdministratorRepository(this.db);

  void create(Administrator admin) {
    db.execute(
      'INSERT INTO Administrators (FirstName, LastName, ShiftName) VALUES (?, ?, ?)',
      [admin.firstName, admin.lastName, admin.shiftName],
    );
  }

  List<Administrator> getAll() {
    final rows = db.select('SELECT * FROM Administrators');
    return rows.map((row) => Administrator.fromMap(row)).toList();
  }

  Administrator? getById(int id) {
    final rows = db.select('SELECT * FROM Administrators WHERE AdminID = ?', [id]);
    if (rows.isEmpty) return null;
    return Administrator.fromMap(rows.first);
  }

  void update(int id, Administrator admin) {
    db.execute(
      'UPDATE Administrators SET FirstName = ?, LastName = ?, ShiftName = ? WHERE AdminID = ?',
      [admin.firstName, admin.lastName, admin.shiftName, id],
    );
  }

  void delete(int id) {
    db.execute('DELETE FROM Administrators WHERE AdminID = ?', [id]);
  }
}