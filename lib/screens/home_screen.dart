// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/service.dart';
import 'booking_screen.dart';
import '../widgets/service_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Service> _services = const [
    Service(name: 'Haircut & Styling', price: 8000, durationMinutes: 45),
    Service(name: 'Wash & Blowout', price: 6000, durationMinutes: 30),
    Service(name: 'Deep Conditioning', price: 10000, durationMinutes: 60),
    Service(name: 'Hair Colour', price: 18000, durationMinutes: 90),
  ];

  Service? _selectedService;

  void _selectService(Service service) {
    setState(() {
      _selectedService = service;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              children: [
                const _SalonHeader(),
                const SizedBox(height: 24),
                const Text(
                  'Salon services',
                  style: TextStyle(
                    fontFamily: 'serif',
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF302018),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Tap a service to select it.',
                  style: TextStyle(fontSize: 14, color: Color(0xFF675246)),
                ),
                const SizedBox(height: 14),
                for (final service in _services)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: ServiceCard(
                      service: service,
                      isSelected: _selectedService == service,
                      onTap: () => _selectService(service),
                    ),
                  ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (context) => BookingScreen(
                            services: _services,
                            initialService: _selectedService,
                          ),
                        ),
                      );
                    },
                    child: const Text('Book an appointment'),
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

class _SalonHeader extends StatelessWidget {
  const _SalonHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF3B271E),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.content_cut,
                size: 19,
                color: Color(0xFFE9CC97),
              ),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Text(
                'SalonBooking',
                style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF302018),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  'assets/salon_header.jpg',
                  fit: BoxFit.cover,
                  excludeFromSemantics: true,
                ),
              ),
              Positioned.fill(
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xF52E1D15),
                        Color(0xA62E1D15),
                        Color(0x662E1D15),
                      ],
                      stops: [0.0, 0.75, 1.0],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                constraints: const BoxConstraints(minHeight: 226),
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.all(24),
                child: const SizedBox(
                  width: 265,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome to\nSalonBooking',
                        style: TextStyle(
                          fontFamily: 'serif',
                          fontSize: 32,
                          height: 1.1,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'A warm, modern hair salon for fresh cuts, expressive colour and everyday hair care.',
                        style: TextStyle(
                          fontSize: 15,
                          height: 1.45,
                          color: Color(0xFFFFF4E2),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
