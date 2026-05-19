import 'package:dart_application_2/domain/Identify.dart';
import 'package:dart_application_2/domain/validation.dart';

// 3. Клиенты
class Client implements Identify {
  @override final String id;
  final String firstName;
  final String lastName;
  final String? phone;
  final String? email;

  Client({required this.id, required this.firstName, required this.lastName, this.phone, this.email});

  Map<String, dynamic> toMap() => {
    "ClientID": id,
    "FirstName": firstName,
    "LastName": lastName,
    "Phone": phone,
    "Email": email,
  };

  factory Client.fromMap(Map<String, dynamic> map) {
    return Client(
      id: map["ClientID"]?.toString() ?? '',
      firstName: map["FirstName"] ?? '',
      lastName: map["LastName"] ?? '',
      phone: map["Phone"],
      email: map["Email"],
    );
  }
}