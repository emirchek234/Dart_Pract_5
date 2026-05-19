import 'package:dart_application_2/domain/Identify.dart';
import 'package:dart_application_2/domain/validation.dart';

// 1. Компьютеры
class Computer implements Identify {
  @override final String id;
  final String name;
  final String? specs;
  final String status;

  Computer({required this.id, required this.name, this.specs, required this.status});

  Map<String, dynamic> toMap() => {
    "ComputerID": id,
    "ComputerName": name,
    "Specifications": specs,
    "Status": status,
  };

  factory Computer.fromMap(Map<String, dynamic> map) {
    return Computer(
      id: map["ComputerID"]?.toString() ?? '',
      name: map["ComputerName"] ?? '',
      specs: map["Specifications"],
      status: map["Status"] ?? '',
    );
  }
}