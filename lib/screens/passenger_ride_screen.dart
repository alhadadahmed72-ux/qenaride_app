import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/upper_egypt_mascot.dart';

class PassengerRideScreen extends StatefulWidget {
  final String vehicleType;

  const PassengerRideScreen({super.key, this.vehicleType = 'موتوسيكل'});

  @override
  State<PassengerRideScreen> createState() => _PassengerRideScreenState();
}

class _PassengerRideScreenState extends State<PassengerRideScreen> {
  bool searching = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => searching = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text('رحلة ${widget.vehicleType}')),
        body: Stack(
          children: [
            Container(
              width: double.infinity,
              height: double.infinity,
              color: AppColors.lightBlue,
              child: const Center(
                child: Icon(Icons.map, size: 100, color: AppColors.primaryBlue),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                ),
                child: searching
                    ? const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircularProgressIndicator(color: AppColors.primaryBlue),
                          SizedBox(height: 12),
                          Text('جاري البحث عن كابتن قريب...'),
                        ],
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const UpperEgyptMascot(size: 54),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: const [
                                    Text(
                                      'كابتن أحمد',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                        color: AppColors.darkBlue,
                                      ),
                                    ),
                                    Text(
                                      '★ 4.9 • موتوسيكل • 20 ج.م',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppColors.textMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: () {},
                                icon: const Icon(Icons.call, color: AppColors.primaryBlue),
                              ),
                              IconButton(
                                onPressed: () {},
                                icon: const Icon(Icons.chat, color: AppColors.accentBlue),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('تأكيد الرحلة'),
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
