// lib/booking_model.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Booking {
  final String name;
  final int guests;
  final DateTime date;
  final TimeOfDay time;

  Booking({
    required this.name,
    required this.guests,
    required this.date,
    required this.time,
  });

  String getFormattedDate() => DateFormat('yyyy-MM-dd').format(date);
  String getFormattedTime(BuildContext context) => time.format(context);
}
