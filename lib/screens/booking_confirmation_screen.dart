// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/service.dart';

class BookingConfirmationScreen extends StatelessWidget {
  const BookingConfirmationScreen({
    super.key,
    required this.customerName,
    required this.phoneNumber,
    required this.service,
    required this.appointmentTime,
  });

  final String customerName;
  final String phoneNumber;
  final Service service;
  final String appointmentTime;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Appointment confirmation'),
        backgroundColor: const Color(0xFFF8F3EB),
        foregroundColor: const Color(0xFF302018),
      ),
      body: SafeArea(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: const Color(0xFFE8DDD1)),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF2DA),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.check_circle_outline,
                          color: Color(0xFF785125),
                          size: 28,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Booking confirmed',
                        style: TextStyle(
                          fontFamily: 'serif',
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF302018),
                        ),
                      ),
                      const SizedBox(height: 4),
                      _bookingDetail('Customer', customerName),
                      _bookingDetail('Phone number', phoneNumber),
                      _bookingDetail('Service', service.name),
                      _bookingDetail('Appointment time', appointmentTime),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    final navigator = Navigator.of(context);
                    // Close confirmation, then booking, to reveal Home.
                    navigator.pop();
                    navigator.pop();
                  },
                  child: const Text('Return to Home'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _bookingDetail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Color(0xFF675246))),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF302018),
            ),
          ),
        ],
      ),
    );
  }
}
