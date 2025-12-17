// lib/booking_history_page.dart
import 'package:flutter/material.dart';
import 'booking_model.dart';  // Import the booking model

class BookingHistoryPage extends StatelessWidget {
  final List<Booking> bookings;

  BookingHistoryPage({required this.bookings});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Booking History'),
      ),
      body: ListView.builder(
        itemCount: bookings.length,
        itemBuilder: (context, index) {
          final booking = bookings[index];
          return ListTile(
            title: Text('${booking.name} (${booking.guests} guests)'),
            subtitle: Text('${booking.getFormattedDate()} at ${booking.getFormattedTime(context)}'),
          );
        },
      ),
    );
  }
}
