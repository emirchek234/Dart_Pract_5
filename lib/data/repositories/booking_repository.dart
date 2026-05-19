import 'package:sqlite3/sqlite3.dart';
import 'package:dart_application_2/domain/booking.dart';

class BookingRepository {
  final Database db;

  BookingRepository(this.db);

  void create(Booking booking) {
    db.execute(
      'INSERT INTO Bookings (ClientID, ComputerID, AdminID, BookingDate, StartTime, EndTime) VALUES (?, ?, ?, ?, ?, ?)',
      [
        int.parse(booking.clientId),
        int.parse(booking.computerId),
        int.parse(booking.adminId),
        booking.bookingDate,
        booking.startTime,
        booking.endTime,
      ],
    );
  }

  List<Booking> getAll() {
    final rows = db.select('SELECT * FROM Bookings');
    return rows.map((row) => Booking.fromMap(row)).toList();
  }

  void delete(int id) {
    db.execute('DELETE FROM Bookings WHERE BookingID = ?', [id]);
  }
}