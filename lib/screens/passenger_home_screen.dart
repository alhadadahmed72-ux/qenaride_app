import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/upper_egypt_mascot.dart';
import 'passenger_ride_screen.dart';

class PassengerHomeScreen extends StatefulWidget {
  const PassengerHomeScreen({super.key});

  @override
  State<PassengerHomeScreen> createState() => _PassengerHomeScreenState();
}

class _PassengerHomeScreenState extends State<PassengerHomeScreen> {
  String selectedVehicle = 'موتوسيكل';

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('QenaRide • راكب')),
        body: Stack(
          children: [
            Container(
              width: double.infinity,
              height: double.infinity,
              color: AppColors.lightBlue,
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.map, size: 90, color: AppColors.primaryBlue),
                  SizedBox(height: 8),
                  Text(
                    'موقعك الحالي على الخريطة',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: AppColors.darkBlue,
                    ),
                  ),
                  SizedBox(height: 180),
                ],
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        UpperEgyptMascot(size: 48),
                        SizedBox(width: 10),
                        Text(
                          'اطلب مشوارك',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: AppColors.darkBlue,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    DropdownButtonFormField<String>(
                      value: selectedVehicle,
                      decoration: InputDecoration(
                        labelText: 'نوع المركبة',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      items: const [
                        DropdownMenuItem(value: 'موتوسيكل', child: Text('موتوسيكل')),
                        DropdownMenuItem(value: 'توك توك', child: Text('توك توك')),
                        DropdownMenuItem(value: 'عربية', child: Text('عربية')),
                      ],
                      onChanged: (v) => setState(() => selectedVehicle = v!),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PassengerRideScreen(vehicleType: selectedVehicle),
                          ),
                        ),
                        icon: const Icon(Icons.search),
                        label: const Text('ابحث عن كابتن'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
