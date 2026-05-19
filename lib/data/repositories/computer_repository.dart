import 'package:sqlite3/sqlite3.dart';
import 'package:dart_application_2/domain/computer.dart';

class ComputerRepository {
  final Database db;

  ComputerRepository(this.db);

  void create(Computer computer) {
    db.execute(
      'INSERT INTO Computers (ComputerName, Specifications, Status) VALUES (?, ?, ?)',
      [computer.name, computer.specs, computer.status],
    );
  }

  List<Computer> getAll() {
    final rows = db.select('SELECT * FROM Computers');
    return rows.map((row) => Computer.fromMap(row)).toList();
  }

  Computer? getById(int id) {
    final rows = db.select('SELECT * FROM Computers WHERE ComputerID = ?', [id]);
    if (rows.isEmpty) return null;
    return Computer.fromMap(rows.first);
  }

  void update(int id, Computer computer) {
    db.execute(
      'UPDATE Computers SET ComputerName = ?, Specifications = ?, Status = ? WHERE ComputerID = ?',
      [computer.name, computer.specs, computer.status, id],
    );
  }

  void delete(int id) {
    db.execute('DELETE FROM Computers WHERE ComputerID = ?', [id]);
  }
}