import 'package:flutter/material.dart';
import 'promo.dart';
import 'check_in_nfc_page.dart';
import 'card.dart';
import 'riwayat.dart';  // Pastikan halaman RiwayatPage sudah diimport
import 'akun.dart';

class BerandaPage extends StatefulWidget {
  const BerandaPage({super.key});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8CEDA),

      // ================== BODY BERUBAH SESUAI INDEX ==================
      body: _buildPage(),

      // ================== BOTTOM NAVIGATION ==================
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: const Color(0xFFE26D88),
        unselectedItemColor: Colors.grey.shade600,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Beranda"),
          BottomNavigationBarItem(icon: Icon(Icons.local_offer), label: "Promo"),
          BottomNavigationBarItem(icon: Icon(Icons.credit_card), label: "Card"),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "Riwayat"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Akun"),
        ],
      ),
    );
  }

  // =================================================================
  //  PAGE MANAGER
  // =================================================================
  Widget _buildPage() {
    switch (_currentIndex) {
      case 0:
        return _buildBeranda();
      case 1:
        return const PromoPage();
      case 2:
        return const CardMemberPage();
      case 3:
        return const RiwayatPage();  // Navigasi ke halaman RiwayatPage
      case 4:
        return const AkunPage();
      default:
        return _buildBeranda();
    }
  }

  // =================================================================
  //  HALAMAN BERANDA
  // =================================================================
  Widget _buildBeranda() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildUserInfoCard(),
            const SizedBox(height: 20),

            _buildCheckInCard(context),
            const SizedBox(height: 16),

            _buildTransaksiCard(context),  // Tombol ini akan menuju ke RiwayatPage
          ],
        ),
      ),
    );
  }

  // =================================================================
  //  CARD INFORMASI MEMBER
  // =================================================================
  Widget _buildUserInfoCard() {
    String nama = "Budi Santoso";
    String email = "budi@example.com";
    String hp = "08123456789";
    int sisaHari = 3;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 18,
            offset: const Offset(0, 6),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // PROFIL HEADER
          Row(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundColor: const Color(0xFFE26D88),
                child: const Icon(Icons.person, size: 40, color: Colors.white),
              ),
              const SizedBox(width: 18),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nama,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(email, style: TextStyle(color: Colors.grey.shade700)),
                  Text(hp, style: TextStyle(color: Colors.grey.shade700)),
                ],
              ),
            ],
          ),

          const SizedBox(height: 20),

          // STATUS MEMBER
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFFDE3EA),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const Icon(Icons.verified, color: Color(0xFFE26D88)),
                const SizedBox(width: 10),
                Text(
                  "Sisa masa aktif member: $sisaHari hari",
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // WARNING MASA HABIS
          if (sisaHari <= 5)
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFFDD9D9),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: const [
                  Icon(Icons.warning_amber_rounded, color: Colors.red),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "Masa aktif member hampir habis. Segera perpanjang sekarang.",
                      style: TextStyle(color: Colors.red, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  // =================================================================
  //  CARD CHECK IN
  // =================================================================
  Widget _buildCheckInCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF38EAA),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.nfc, size: 42, color: Colors.white),
          const SizedBox(width: 18),
          const Expanded(
            child: Text(
              "Tap kartu Anda ke NFC Reader untuk Check In",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFFE26D88),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CheckInNfcPage()));
            },
            child: const Text("Check In"),
          ),
        ],
      ),
    );
  }

  // =================================================================
  //  CARD RIWAYAT
  // =================================================================
  Widget _buildTransaksiCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.receipt_long,
              size: 42, color: Color(0xFFE26D88)),
          const SizedBox(width: 18),
          const Expanded(
            child: Text(
              "Lihat transaksi atau pembayaran terbaru Anda",
              style: TextStyle(fontSize: 16),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE26D88),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RiwayatPage()),  // Navigasi ke RiwayatPage
              );
            },
            child: const Text("Riwayat"),
          ),
        ],
      ),
    );
  }
}
