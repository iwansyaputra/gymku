import 'package:flutter/material.dart';

class CheckInNfcPage extends StatefulWidget {
  const CheckInNfcPage({super.key});

  @override
  State<CheckInNfcPage> createState() => _CheckInNfcPageState();
}

class _CheckInNfcPageState extends State<CheckInNfcPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  String statusText = "Tap tombol untuk mulai scan NFC";

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 0.85, end: 1.15).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void startScan() async {
    setState(() {
      statusText = "Mendekatkan kartu ke NFC...";
    });

    // Simulasi delay membaca kartu NFC
    await Future.delayed(const Duration(seconds: 3));

    setState(() {
      statusText = "Check-in berhasil! Selamat berlatih 💪";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8CEDA), // soft pink
      appBar: AppBar(
        backgroundColor: const Color(0xFFE26D88), // rose pink
        title: const Text("Check In NFC"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // === ANIMASI ICON NFC ===
          ScaleTransition(
            scale: _animation,
            child: Icon(
              Icons.nfc_rounded,
              size: 150,
              color: const Color(0xFFE26D88),
            ),
          ),

          const SizedBox(height: 40),

          Text(
            statusText,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 60),

          // === BUTTON MULAI SCAN ===
          ElevatedButton(
            onPressed: startScan,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE26D88),
              padding: const EdgeInsets.symmetric(
                horizontal: 40,
                vertical: 16,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Text(
              "Mulai Scan NFC",
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
