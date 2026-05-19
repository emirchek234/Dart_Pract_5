import 'package:dart_application_2/domain/Identify.dart';
import 'package:dart_application_2/domain/validation.dart';

// 4. Администраторы
class Administrator implements Identify {
  @override final String id;
  final String firstName;
  final String lastName;
  final String? shiftName;

  Administrator({required this.id, required this.firstName, required this.lastName, this.shiftName});

  Map<String, dynamic> toMap() => {
    "AdminID": id,
    "FirstName": firstName,
    "LastName": lastName,
    "ShiftName": shiftName,
  };

  factory Administrator.fromMap(Map<String, dynamic> map) {
    return Administrator(
      id: map["AdminID"]?.toString() ?? '',
      firstName: map["FirstName"] ?? '',
      lastName: map["LastName"] ?? '',
      shiftName: map["ShiftName"],
    );
  }
}