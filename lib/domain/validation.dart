class Validators {
  static bool isNotEmpty(String? value) {
    return value != null && value.trim().isNotEmpty;
  }

  static bool isValidName(String? name) {
    if (!isNotEmpty(name)) return false;
    return name!.trim().length >= 2;
  }

  static bool isValidPhone(String? phone) {
    if (!isNotEmpty(phone)) return false;
    final trimmed = phone!.trim();
    return trimmed.startsWith('+') && trimmed.length >= 10;
  }

  static bool isValidTime(String? time) {
    if (!isNotEmpty(time)) return false;
    final timeRegex = RegExp(r'^([01]?[0-9]|2[0-3]):[0-5][0-9]$');
    return timeRegex.hasMatch(time!.trim());
  }

  static bool isPositiveNumber(int? value) {
    return value != null && value > 0;
  }

  static String? validateRequired(String? value, String fieldName) {
    if (!isNotEmpty(value)) {
      return '$fieldName не может быть пустым';
    }
    return null;
  }

  static String? validateName(String? name, String fieldName) {
    if (!isValidName(name)) {
      return '$fieldName должно содержать минимум 2 символа';
    }
    return null;
  }

  static String? validatePhone(String? phone) {
    if (!isValidPhone(phone)) {
      return 'Телефон должен начинаться с + и содержать минимум 10 символов';
    }
    return null;
  }

  static String? validateTime(String? time, String fieldName) {
    if (!isValidTime(time)) {
      return '$fieldName должно быть в формате ЧЧ:ММ (например, 14:30)';
    }
    return null;
  }

  static String? validatePositiveNumber(int? value, String fieldName) {
    if (value == null || value <= 0) {
      return '$fieldName должно быть больше 0';
    }
    return null;
  }
}