import 'package:sqlite3/sqlite3.dart';
import 'package:dart_application_2/domain/client.dart';

class ClientRepository {
  final Database db;

  ClientRepository(this.db);

  void create(Client client) {
    db.execute(
      'INSERT INTO Clients (FirstName, LastName, Phone, Email) VALUES (?, ?, ?, ?)',
      [client.firstName, client.lastName, client.phone, client.email],
    );
  }

  List<Client> getAll() {
    final rows = db.select('SELECT * FROM Clients');
    return rows.map((row) => Client.fromMap(row)).toList();
  }

  Client? getById(int id) {
    final rows = db.select('SELECT * FROM Clients WHERE ClientID = ?', [id]);
    if (rows.isEmpty) return null;
    return Client.fromMap(rows.first);
  }

  void update(int id, Client client) {
    db.execute(
      'UPDATE Clients SET FirstName = ?, LastName = ?, Phone = ?, Email = ? WHERE ClientID = ?',
      [client.firstName, client.lastName, client.phone, client.email, id],
    );
  }

  void delete(int id) {
    db.execute('DELETE FROM Clients WHERE ClientID = ?', [id]);
  }
}