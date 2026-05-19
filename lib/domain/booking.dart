import 'package:dart_application_2/domain/Identify.dart';
import 'package:dart_application_2/domain/validation.dart';

// 5. Бронирования
class Booking implements Identify {
  @override final String id;
  final String clientId;
  final String computerId;
  final String adminId;
  final DateTime bookingDate;
  final String startTime;
  final String endTime;

  Booking({
    required this.id,
    required this.clientId,
    required this.computerId,
    required this.adminId,
    required this.bookingDate,
    required this.startTime,
    required this.endTime,
  });

  Map<String, dynamic> toMap() => {
    "BookingID": id,
    "ClientID": clientId,
    "ComputerID": computerId,
    "AdminID": adminId,
    "BookingDate": bookingDate.toIso8601String().split('T').first,
    "StartTime": startTime,
    "EndTime": endTime,
  };

  factory Booking.fromMap(Map<String, dynamic> map) {
    return Booking(
      id: map["BookingID"]?.toString() ?? '',
      clientId: map["ClientID"]?.toString() ?? '',
      computerId: map["ComputerID"]?.toString() ?? '',
      adminId: map["AdminID"]?.toString() ?? '',
      bookingDate: DateTime.parse(map["BookingDate"] as String),
      startTime: map["StartTime"] ?? '',
      endTime: map["EndTime"] ?? '',
    );
  }
}