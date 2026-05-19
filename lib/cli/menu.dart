import 'dart:io';
import 'input_helper.dart';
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

class Menu {
  final ClientRepository clients;
  final ComputerRepository computers;
  final GameRepository games;
  final AdministratorRepository admins;
  final BookingRepository bookings;

  Menu({
    required this.clients,
    required this.computers,
    required this.games,
    required this.admins,
    required this.bookings,
  });

  void run() {
    bool exit = false;
    while (!exit) {
      print('');
      print('=== КОМПЬЮТЕРНЫЙ КЛУБ ===');
      print('1. Клиенты');
      print('2. Компьютеры');
      print('3. Игры');
      print('4. Администраторы');
      print('5. Бронирования');
      print('0. Выход');
      print('');
      stdout.write('Выберите пункт меню: ');

      String? choice = stdin.readLineSync();
      switch (choice) {
        case '1':
          _clientMenu();
          break;
        case '2':
          _computerMenu();
          break;
        case '3':
          _gameMenu();
          break;
        case '4':
          _adminMenu();
          break;
        case '5':
          _bookingMenu();
          break;
        case '0':
          exit = true;
          print('До свидания!');
          break;
        default:
          print('Неверный выбор. Попробуйте снова.');
      }
    }
  }

  void _clientMenu() {
    while (true) {
      print('');
      print('--- КЛИЕНТЫ ---');
      print('1. Показать всех');
      print('2. Добавить клиента');
      print('3. Изменить клиента');
      print('4. Удалить клиента');
      print('0. Назад');
      stdout.write('Выберите действие: ');

      switch (stdin.readLineSync()) {
        case '1':
          var list = clients.getAll();
          if (list.isEmpty) {
            print('Список клиентов пуст');
          } else {
            for (var c in list) {
              print('${c.id} | ${c.firstName} ${c.lastName} | ${c.phone}');
            }
          }
          InputHelper.pause();
          break;
        case '2':
          clients.create(Client(
            id: '0',
            firstName: InputHelper.askName('Имя: ', 'Имя'),
            lastName: InputHelper.askName('Фамилия: ', 'Фамилия'),
            phone: InputHelper.askPhone('Телефон: '),
            email: InputHelper.askRequired('Email: ', 'Email'),
          ));
          print('Клиент добавлен');
          break;
        case '3':
          int id = InputHelper.askPositiveInt('ID клиента: ', 'ID');
          var c = clients.getById(id);
          if (c == null) {
            print('Клиент не найден');
            break;
          }
          clients.update(id, Client(
            id: id.toString(),
            firstName: InputHelper.askName('Новое имя: ', 'Имя'),
            lastName: InputHelper.askName('Новая фамилия: ', 'Фамилия'),
            phone: InputHelper.askPhone('Новый телефон: '),
            email: InputHelper.askRequired('Новый email: ', 'Email'),
          ));
          print('Клиент обновлён');
          break;
        case '4':
          clients.delete(InputHelper.askPositiveInt('ID клиента для удаления: ', 'ID'));
          print('Клиент удалён');
          break;
        case '0':
          return;
        default:
          print('Неверный выбор');
      }
    }
  }

  void _computerMenu() {
    while (true) {
      print('');
      print('--- КОМПЬЮТЕРЫ ---');
      print('1. Показать все');
      print('2. Добавить компьютер');
      print('3. Изменить компьютер');
      print('4. Удалить компьютер');
      print('0. Назад');
      stdout.write('Выберите действие: ');

      switch (stdin.readLineSync()) {
        case '1':
          var list = computers.getAll();
          if (list.isEmpty) {
            print('Список компьютеров пуст');
          } else {
            for (var c in list) {
              print('${c.id} | ${c.name} | ${c.status}');
            }
          }
          InputHelper.pause();
          break;
        case '2':
          computers.create(Computer(
            id: '0',
            name: InputHelper.askRequired('Название компьютера: ', 'Название'),
            specs: InputHelper.askRequired('Характеристики: ', 'Характеристики'),
            status: 'Available',
          ));
          print('Компьютер добавлен');
          break;
        case '3':
          int id = InputHelper.askPositiveInt('ID компьютера: ', 'ID');
          var c = computers.getById(id);
          if (c == null) {
            print('Компьютер не найден');
            break;
          }
          computers.update(id, Computer(
            id: id.toString(),
            name: InputHelper.askRequired('Новое название: ', 'Название'),
            specs: InputHelper.askRequired('Новые характеристики: ', 'Характеристики'),
            status: InputHelper.askRequired('Новый статус: ', 'Статус'),
          ));
          print('Компьютер обновлён');
          break;
        case '4':
          computers.delete(InputHelper.askPositiveInt('ID компьютера для удаления: ', 'ID'));
          print('Компьютер удалён');
          break;
        case '0':
          return;
        default:
          print('Неверный выбор');
      }
    }
  }

  void _gameMenu() {
    while (true) {
      print('');
      print('--- ИГРЫ ---');
      print('1. Показать все');
      print('2. Добавить игру');
      print('3. Изменить игру');
      print('4. Удалить игру');
      print('0. Назад');
      stdout.write('Выберите действие: ');

      switch (stdin.readLineSync()) {
        case '1':
          var list = games.getAll();
          if (list.isEmpty) {
            print('Список игр пуст');
          } else {
            for (var g in list) {
              print('${g.id} | ${g.name} | ${g.genre} | ${g.releaseYear}');
            }
          }
          InputHelper.pause();
          break;
        case '2':
          games.create(Game(
            id: '0',
            name: InputHelper.askRequired('Название игры: ', 'Название'),
            genre: InputHelper.askRequired('Жанр: ', 'Жанр'),
            releaseYear: InputHelper.askPositiveInt('Год выпуска: ', 'Год'),
          ));
          print('Игра добавлена');
          break;
        case '3':
          int id = InputHelper.askPositiveInt('ID игры: ', 'ID');
          var g = games.getById(id);
          if (g == null) {
            print('Игра не найдена');
            break;
          }
          games.update(id, Game(
            id: id.toString(),
            name: InputHelper.askRequired('Новое название: ', 'Название'),
            genre: InputHelper.askRequired('Новый жанр: ', 'Жанр'),
            releaseYear: InputHelper.askPositiveInt('Новый год: ', 'Год'),
          ));
          print('Игра обновлена');
          break;
        case '4':
          games.delete(InputHelper.askPositiveInt('ID игры для удаления: ', 'ID'));
          print('Игра удалена');
          break;
        case '0':
          return;
        default:
          print('Неверный выбор');
      }
    }
  }

  void _adminMenu() {
    while (true) {
      print('');
      print('--- АДМИНИСТРАТОРЫ ---');
      print('1. Показать всех');
      print('2. Добавить администратора');
      print('3. Изменить администратора');
      print('4. Удалить администратора');
      print('0. Назад');
      stdout.write('Выберите действие: ');

      switch (stdin.readLineSync()) {
        case '1':
          var list = admins.getAll();
          if (list.isEmpty) {
            print('Список администраторов пуст');
          } else {
            for (var a in list) {
              print('${a.id} | ${a.firstName} ${a.lastName} | ${a.shiftName}');
            }
          }
          InputHelper.pause();
          break;
        case '2':
          admins.create(Administrator(
            id: '0',
            firstName: InputHelper.askName('Имя: ', 'Имя'),
            lastName: InputHelper.askName('Фамилия: ', 'Фамилия'),
            shiftName: InputHelper.askRequired('Название смены: ', 'Смена'),
          ));
          print('Администратор добавлен');
          break;
        case '3':
          int id = InputHelper.askPositiveInt('ID администратора: ', 'ID');
          var a = admins.getById(id);
          if (a == null) {
            print('Администратор не найден');
            break;
          }
          admins.update(id, Administrator(
            id: id.toString(),
            firstName: InputHelper.askName('Новое имя: ', 'Имя'),
            lastName: InputHelper.askName('Новая фамилия: ', 'Фамилия'),
            shiftName: InputHelper.askRequired('Новая смена: ', 'Смена'),
          ));
          print('Администратор обновлён');
          break;
        case '4':
          admins.delete(InputHelper.askPositiveInt('ID администратора для удаления: ', 'ID'));
          print('Администратор удалён');
          break;
        case '0':
          return;
        default:
          print('Неверный выбор');
      }
    }
  }

  void _bookingMenu() {
    while (true) {
      print('');
      print('--- БРОНИРОВАНИЯ ---');
      print('1. Показать все');
      print('2. Создать бронирование');
      print('3. Удалить бронирование');
      print('0. Назад');
      stdout.write('Выберите действие: ');

      switch (stdin.readLineSync()) {
        case '1':
          var list = bookings.getAll();
          if (list.isEmpty) {
            print('Список бронирований пуст');
          } else {
            for (var b in list) {
              print('${b.id} | Клиент: ${b.clientId} | ПК: ${b.computerId} | ${b.bookingDate} ${b.startTime}-${b.endTime}');
            }
          }
          InputHelper.pause();
          break;
        case '2':
          String start = InputHelper.askTime('Время начала (ЧЧ:ММ): ', 'Время начала');
          String end = InputHelper.askTime('Время окончания (ЧЧ:ММ): ', 'Время окончания');
          if (!_isEndTimeAfterStartTime(start, end)) {
            print('Ошибка: Время окончания должно быть позже времени начала');
            break;
          }
          bookings.create(Booking(
            id: '0',
            clientId: InputHelper.askPositiveInt('ID клиента: ', 'ID').toString(),
            computerId: InputHelper.askPositiveInt('ID компьютера: ', 'ID').toString(),
            adminId: InputHelper.askPositiveInt('ID администратора: ', 'ID').toString(),
            bookingDate: DateTime.parse(InputHelper.askDate('Дата (ЧЧ:ММ): ')),
            startTime: start,
            endTime: end,
          ));
          print('Бронирование создано');
          break;
        case '3':
          bookings.delete(InputHelper.askPositiveInt('ID бронирования для удаления: ', 'ID'));
          print('Бронирование удалено');
          break;
        case '0':
          return;
        default:
          print('Неверный выбор');
      }
    }
  }

  bool _isEndTimeAfterStartTime(String startTime, String endTime) {
    try {
      var startParts = startTime.split(':');
      var endParts = endTime.split(':');
      int startMinutes = int.parse(startParts[0]) * 60 + int.parse(startParts[1]);
      int endMinutes = int.parse(endParts[0]) * 60 + int.parse(endParts[1]);
      return endMinutes > startMinutes;
    } catch (e) {
      return false;
    }
  }
}