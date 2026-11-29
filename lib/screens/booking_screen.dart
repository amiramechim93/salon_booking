// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/service.dart';
import '../widgets/service_card.dart';
import 'booking_confirmation_screen.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key, required this.services, this.initialService});

  final List<Service> services;
  final Service? initialService;

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  late Service? _selectedService = widget.initialService;
  String? _selectedTime;
  String? _validationMessage;

  final List<String> _availableTimes = const [
    '9:00 AM',
    '10:30 AM',
    '12:00 PM',
    '2:00 PM',
    '3:30 PM',
    '5:00 PM',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _confirmBooking() {
    final name = _nameController.text.trim();
    final phoneNumber = _phoneController.text.trim();
    final service = _selectedService;
    final appointmentTime = _selectedTime;
    if (name.isEmpty ||
        phoneNumber.isEmpty ||
        service == null ||
        appointmentTime == null) {
      setState(() {
        _validationMessage =
            'Please enter your details and select a service and time.';
      });
      return;
    }

    if (!_isValidPhoneNumber(phoneNumber)) {
      setState(() {
        _validationMessage = 'Please enter a phone number with 7 to 15 digits.';
      });
      return;
    }

    setState(() {
      _validationMessage = null;
    });
    FocusScope.of(context).unfocus();
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => BookingConfirmationScreen(
          customerName: name,
          phoneNumber: phoneNumber,
          service: service,
          appointmentTime: appointmentTime,
        ),
      ),
    );
  }

  bool _isValidPhoneNumber(String phoneNumber) {
    int digitCount = 0;
    for (int index = 0; index < phoneNumber.length; index++) {
      final character = phoneNumber[index];
      if ('0123456789'.contains(character)) {
        digitCount++;
      } else if (character == '+' && index == 0) {
        continue;
      } else if (!' -()'.contains(character)) {
        return false;
      }
    }
    return digitCount >= 7 && digitCount <= 15;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book an appointment'),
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
                const Text(
                  'Your details',
                  style: TextStyle(
                    fontFamily: 'serif',
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF302018),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _nameController,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Full name',
                    hintText: 'Enter your full name',
                    prefixIcon: Icon(Icons.person_outline),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Phone number',
                    hintText: 'Enter your phone number',
                    prefixIcon: Icon(Icons.phone_outlined),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Choose a service',
                  style: TextStyle(
                    fontFamily: 'serif',
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF302018),
                  ),
                ),
                const SizedBox(height: 10),
                for (final service in widget.services)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: ServiceCard(
                      service: service,
                      isSelected: _selectedService == service,
                      onTap: () {
                        setState(() {
                          _selectedService = service;
                        });
                      },
                    ),
                  ),
                const SizedBox(height: 14),
                const Text(
                  'Choose an appointment time',
                  style: TextStyle(
                    fontFamily: 'serif',
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF302018),
                  ),
                ),
                const SizedBox(height: 8),
                for (final time in _availableTimes)
                  Card(
                    color: _selectedTime == time
                        ? const Color(0xFFFFF2DA)
                        : Colors.white,
                    child: RadioListTile<String>(
                      title: Text(time),
                      value: time,
                      // Retain the radio API taught in the course.
                      // ignore: deprecated_member_use
                      groupValue: _selectedTime,
                      activeColor: const Color(0xFF785125),
                      // ignore: deprecated_member_use
                      onChanged: (value) {
                        setState(() {
                          _selectedTime = value;
                        });
                      },
                    ),
                  ),
                const SizedBox(height: 16),
                if (_validationMessage != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Text(
                      _validationMessage!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _confirmBooking,
                    child: const Text('Confirm Booking'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
