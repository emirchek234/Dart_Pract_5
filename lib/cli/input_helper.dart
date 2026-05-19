import 'dart:io';
import '../domain/validation.dart';

class InputHelper {
  static String askRequired(String prompt, String fieldName) {
    while (true) {
      stdout.write(prompt);
      String? input = stdin.readLineSync();
      String? error = Validators.validateRequired(input, fieldName);
      if (error == null) return input!.trim();
      print('Ошибка: $error');
    }
  }

  static String askName(String prompt, String fieldName) {
    while (true) {
      stdout.write(prompt);
      String? input = stdin.readLineSync();
      String? error = Validators.validateName(input, fieldName);
      if (error == null) return input!.trim();
      print('Ошибка: $error');
    }
  }

  static String askPhone(String prompt) {
    while (true) {
      stdout.write(prompt);
      String? input = stdin.readLineSync();
      String? error = Validators.validatePhone(input);
      if (error == null) return input!.trim();
      print('Ошибка: $error');
    }
  }

  static String askTime(String prompt, String fieldName) {
    while (true) {
      stdout.write(prompt);
      String? input = stdin.readLineSync();
      String? error = Validators.validateTime(input, fieldName);
      if (error == null) return input!.trim();
      print('Ошибка: $error');
    }
  }

  static int askPositiveInt(String prompt, String fieldName) {
    while (true) {
      stdout.write(prompt);
      String? input = stdin.readLineSync();
      int? value = int.tryParse(input?.trim() ?? '');
      String? error = Validators.validatePositiveNumber(value, fieldName);
      if (error == null) return value!;
      print('Ошибка: $error');
    }
  }

  static String askDate(String prompt) {
    while (true) {
      stdout.write(prompt);
      String? input = stdin.readLineSync();
      if (input == null || input.trim().isEmpty) {
        print('Ошибка: Дата не может быть пустой');
        continue;
      }
      try {
        DateTime.parse(input.trim());
        return input.trim();
      } catch (e) {
        print('Ошибка: Введите дату в формате ЧЧ:ММ');
      }
    }
  }

  static void pause() {
    stdout.write('\nНажмите Enter для продолжения...');
    stdin.readLineSync();
  }
}