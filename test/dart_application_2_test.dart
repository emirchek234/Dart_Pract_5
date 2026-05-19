import 'package:test/test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:dart_application_2/data/database.dart';
import 'package:dart_application_2/data/repositories/client_repository.dart';
import 'package:dart_application_2/data/repositories/computer_repository.dart';
import 'package:dart_application_2/data/repositories/game_repository.dart';
import 'package:dart_application_2/data/repositories/admin_repository.dart';
import 'package:dart_application_2/data/repositories/booking_repository.dart';
import 'package:dart_application_2/domain/client.dart';
import 'package:dart_application_2/domain/computer.dart';
import 'package:dart_application_2/domain/game.dart';
import 'package:dart_application_2/domain/admin.dart';
import 'package:dart_application_2/domain/booking.dart';
import 'package:dart_application_2/domain/validation.dart';

void main() {
  late ComputerClubDatabase db;
  late ClientRepository clientRepo;
  late ComputerRepository computerRepo;
  late GameRepository gameRepo;
  late AdministratorRepository adminRepo;
  late BookingRepository bookingRepo;

  setUp(() {
    // In-memory база для изолированных тестов
    db = ComputerClubDatabase(':memory:');
    clientRepo = ClientRepository(db.sqlite);
    computerRepo = ComputerRepository(db.sqlite);
    gameRepo = GameRepository(db.sqlite);
    adminRepo = AdministratorRepository(db.sqlite);
    bookingRepo = BookingRepository(db.sqlite);
  });

  tearDown(() {
    db.dispose();
  });

  group('Валидация данных (Validators)', () {
    test('1. validateRequired: пустая строка возвращает ошибку', () {
      final result = Validators.validateRequired('', 'Поле');
      expect(result, isNotNull);
      expect(result, contains('не может быть пустым'));
    });

    test('2. validateRequired: строка только из пробелов возвращает ошибку', () {
      final result = Validators.validateRequired('   ', 'Поле');
      expect(result, isNotNull);
    });

    test('3. validateRequired: корректная строка возвращает null', () {
      expect(Validators.validateRequired('Тест', 'Поле'), isNull);
    });

    test('4. validateName: имя менее 2 символов возвращает ошибку', () {
      expect(Validators.validateName('А', 'Имя'), isNotNull);
    });

    test('5. validateName: корректное имя возвращает null', () {
      expect(Validators.validateName('Иван', 'Имя'), isNull);
    });

    test('6. validatePhone: телефон без + возвращает ошибку', () {
      final result = Validators.validatePhone('9001234567');
      expect(result, isNotNull);
      expect(result, contains('начинаться с +'));
    });

    test('7. validatePhone: корректный телефон возвращает null', () {
      expect(Validators.validatePhone('+79001234567'), isNull);
    });

    test('8. validateTime: некорректный формат возвращает ошибку', () {
      expect(Validators.validateTime('25:00', 'Время'), isNotNull);
    });

    test('9. validateTime: корректный формат ЧЧ:ММ возвращает null', () {
      expect(Validators.validateTime('14:30', 'Время'), isNull);
    });

    test('10. validatePositiveNumber: ноль или отрицательное число возвращает ошибку', () {
      expect(Validators.validatePositiveNumber(0, 'ID'), isNotNull);
      expect(Validators.validatePositiveNumber(-5, 'ID'), isNotNull);
    });

    test('11. validatePositiveNumber: положительное число возвращает null', () {
      expect(Validators.validatePositiveNumber(1, 'ID'), isNull);
    });
  });

  group('CRUD и связи в БД', () {
    test('12. Добавление и получение клиента', () {
      clientRepo.create(Client(id: '0', firstName: 'Алексей', lastName: 'Петров', phone: '+79001112233', email: 'alex@test.ru'));
      final clients = clientRepo.getAll();
      expect(clients.length, 1);
      expect(clients.first.firstName, 'Алексей');
    });

    test('13. Добавление и получение компьютера', () {
      computerRepo.create(Computer(id: '0', name: 'PC-01', specs: 'RTX 3060', status: 'Available'));
      final computers = computerRepo.getAll();
      expect(computers.length, 1);
      expect(computers.first.status, 'Available');
    });

    test('14. Добавление и получение игры', () {
      gameRepo.create(Game(id: '0', name: 'CS2', genre: 'Shooter', releaseYear: 2023));
      final games = gameRepo.getAll();
      expect(games.length, 1);
      expect(games.first.releaseYear, 2023);
    });

    test('15. Добавление и получение администратора', () {
      adminRepo.create(Administrator(id: '0', firstName: 'Ольга', lastName: 'Сидорова', shiftName: 'День'));
      final admins = adminRepo.getAll();
      expect(admins.length, 1);
      expect(admins.first.shiftName, 'День');
    });

    test('16. Создание бронирования с привязкой к существующим сущностям', () {
      // Создаём зависимые сущности
      clientRepo.create(Client(id: '0', firstName: 'Иван', lastName: 'Иванов', phone: '+79000000001'));
      computerRepo.create(Computer(id: '0', name: 'PC-1', specs: 'Specs', status: 'Available'));
      adminRepo.create(Administrator(id: '0', firstName: 'Анна', lastName: 'Анна', shiftName: 'Ночь'));

      // Получаем реальные ID, присвоенные SQLite
      final clientId = clientRepo.getAll().first.id;
      final computerId = computerRepo.getAll().first.id;
      final adminId = adminRepo.getAll().first.id;

      bookingRepo.create(Booking(
        id: '0',
        clientId: clientId,
        computerId: computerId,
        adminId: adminId,
        bookingDate: DateTime.parse('2026-05-20'),
        startTime: '10:00',
        endTime: '12:00',
      ));

      final bookings = bookingRepo.getAll();
      expect(bookings.length, 1);
      expect(bookings.first.bookingDate, '2026-05-20');
    });

    test('17. Foreign Key: бронирование с несуществующим clientId вызывает ошибку БД', () {
      computerRepo.create(Computer(id: '0', name: 'PC-1', specs: 'Specs', status: 'Available'));
      adminRepo.create(Administrator(id: '0', firstName: 'Тест', lastName: 'Тест', shiftName: 'Смена'));

      final computerId = computerRepo.getAll().first.id;
      final adminId = adminRepo.getAll().first.id;

      expect(
        () => bookingRepo.create(Booking(
          id: '0',
          clientId: '99999', // Несуществующий клиент
          computerId: computerId,
          adminId: adminId,
          bookingDate: DateTime.parse('2026-05-20'),
          startTime: '14:00',
          endTime: '16:00',
        )),
        throwsA(isA<SqliteException>()),
      );
    });

    test('18. "Показать всё": получение всех записей из БД', () {
      gameRepo.create(Game(id: '0', name: 'Dota 2', genre: 'MOBA', releaseYear: 2013));
      gameRepo.create(Game(id: '0', name: 'Valorant', genre: 'Shooter', releaseYear: 2020));

      final games = gameRepo.getAll();
      expect(games.length, 2);
      expect(games.map((g) => g.name), containsAll(['Dota 2', 'Valorant']));
    });

    test('19. Удаление сущности', () {
      clientRepo.create(Client(id: '0', firstName: 'Удаляемый', lastName: 'Клиент', phone: '+79999999999'));
      expect(clientRepo.getAll().length, 1);

      final idToDelete = clientRepo.getAll().first.id;
      clientRepo.delete(int.parse(idToDelete));

      expect(clientRepo.getAll().length, 0);
    });

    test('20. Обновление данных компьютера', () {
      computerRepo.create(Computer(id: '0', name: 'OldPC', specs: 'Old', status: 'Available'));
      final id = computerRepo.getAll().first.id;

      computerRepo.update(int.parse(id), Computer(
        id: id,
        name: 'NewPC',
        specs: 'New Specs',
        status: 'Maintenance',
      ));

      final updated = computerRepo.getAll().first;
      expect(updated.name, 'NewPC');
      expect(updated.status, 'Maintenance');
    });
  });
}