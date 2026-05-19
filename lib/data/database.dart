import 'dart:io';
import 'package:sqlite3/sqlite3.dart';
import 'package:path/path.dart' as p;


class ComputerClubDatabase {
  final Database _sqlite;
  Database get sqlite => _sqlite;

  ComputerClubDatabase(String filePath) : _sqlite = sqlite3.open(filePath) {
    _sqlite.execute('PRAGMA foreign_keys = ON;');
    _createTables();
  }

  factory ComputerClubDatabase.inApp() {
    final path = p.join(Directory.current.path, "ComputerClub.db");
    return ComputerClubDatabase(path);
  }

  void _createTables() {
    // 1. Компьютеры
    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS Computers (
        ComputerID INTEGER PRIMARY KEY AUTOINCREMENT,
        ComputerName TEXT NOT NULL,
        Specifications TEXT,
        Status TEXT NOT NULL
      )
    ''');

    // 2. Игры
    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS Games (
        GameID INTEGER PRIMARY KEY AUTOINCREMENT,
        GameName TEXT NOT NULL,
        Genre TEXT,
        ReleaseYear INTEGER
      )
    ''');

    // 3. Клиенты
    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS Clients (
        ClientID INTEGER PRIMARY KEY AUTOINCREMENT,
        FirstName TEXT NOT NULL,
        LastName TEXT NOT NULL,
        Phone TEXT,
        Email TEXT
      )
    ''');

    // 4. Администраторы
    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS Administrators (
        AdminID INTEGER PRIMARY KEY AUTOINCREMENT,
        FirstName TEXT NOT NULL,
        LastName TEXT NOT NULL,
        ShiftName TEXT
      )
    ''');

    // 5. Бронирования
    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS Bookings (
        BookingID INTEGER PRIMARY KEY AUTOINCREMENT,
        ClientID INTEGER NOT NULL,
        ComputerID INTEGER NOT NULL,
        AdminID INTEGER NOT NULL,
        BookingDate TEXT NOT NULL,
        StartTime TEXT NOT NULL,
        EndTime TEXT NOT NULL,
        FOREIGN KEY (ClientID) REFERENCES Clients(ClientID),
        FOREIGN KEY (ComputerID) REFERENCES Computers(ComputerID),
        FOREIGN KEY (AdminID) REFERENCES Administrators(AdminID)
      )
    ''');
  }

  void dispose() => _sqlite.dispose();
}