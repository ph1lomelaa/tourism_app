import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/attraction.dart';
import '../providers/booking_provider.dart';
import '../providers/auth_provider.dart';
import 'booking_confirmation_screen.dart';

class BookingSummaryScreen extends StatelessWidget {
  final Attraction attraction;
  final DateTime date;
  final String time;
  final int guests;

  const BookingSummaryScreen({
    super.key,
    required this.attraction,
    required this.date,
    required this.time,
    required this.guests,
  });

  @override
  Widget build(BuildContext context) {
    final totalPrice = attraction.price * guests;

    return Scaffold(
      appBar: AppBar(title: const Text('Booking Summary')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(attraction.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(attraction.location),
                    const Divider(height: 24),
                    _buildRow('Date', '${date.day}/${date.month}/${date.year}'),
                    _buildRow('Time', time),
                    _buildRow('Guests', guests.toString()),
                    _buildRow('Duration', attraction.duration),
                    const Divider(height: 24),
                    _buildRow('Price per person', '${attraction.price.toInt()} ₸'),
                    _buildRow('Total', '${totalPrice.toInt()} ₸', isBold: true),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Consumer2<BookingProvider, AuthProvider>(
              builder: (context, bookingProvider, authProvider, _) {
                return ElevatedButton(
                  onPressed: bookingProvider.isLoading
                      ? null
                      : () async {
                          final success = await bookingProvider.createBooking(
                            userId: authProvider.currentUser!.id,
                            attraction: attraction,
                            date: date,
                            time: time,
                            guests: guests,
                          );

                          if (success && context.mounted) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => BookingConfirmationScreen(
                                  booking: bookingProvider.currentBooking!,
                                ),
                              ),
                            );
                          }
                        },
                  child: bookingProvider.isLoading
                      ? const CircularProgressIndicator()
                      : const Text('Confirm Booking'),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            value,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              fontSize: isBold ? 18 : 14,
            ),
          ),
        ],
      ),
    );
  }
}
