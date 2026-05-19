import 'package:sqlite3/sqlite3.dart';
import 'package:dart_application_2/data/database.dart';
import 'package:dart_application_2/data/repositories/client_repository.dart';
import 'package:dart_application_2/data/repositories/computer_repository.dart';
import 'package:dart_application_2/data/repositories/game_repository.dart';
import 'package:dart_application_2/data/repositories/admin_repository.dart';
import 'package:dart_application_2/data/repositories/booking_repository.dart';
import 'package:dart_application_2/cli/menu.dart';

void main() {
  var db = ComputerClubDatabase.inApp();

  var menu = Menu(
    clients: ClientRepository(db.sqlite),
    computers: ComputerRepository(db.sqlite),
    games: GameRepository(db.sqlite),
    admins: AdministratorRepository(db.sqlite),
    bookings: BookingRepository(db.sqlite),
  );

  menu.run();
  db.dispose();
}