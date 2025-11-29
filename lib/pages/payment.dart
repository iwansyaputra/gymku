import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  // Fungsi untuk membuka link pembayaran dari backend (Midtrans)
  Future<void> openPaymentGateway(String paymentUrl) async {
    if (!await launchUrl(Uri.parse(paymentUrl), mode: LaunchMode.externalApplication)) {
      throw Exception('Could not open payment gateway');
    }
  }

  // Fungsi untuk memulai transaksi pembayaran
  Future<void> startPayment(BuildContext context) async {
    try {
      // Gantilah dengan request ke backend untuk mendapatkan link atau Snap Token
      String paymentUrl = await initiatePayment();

      // Buka halaman pembayaran Midtrans menggunakan URL yang didapat
      openPaymentGateway(paymentUrl);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Terjadi kesalahan saat memulai pembayaran")),
      );
    }
  }

  // Fungsi untuk mengambil Snap Token atau URL dari backend
  Future<String> initiatePayment() async {
    // Di sini Anda dapat memanggil API dari backend untuk mendapatkan Snap Token atau payment URL
    // Misalnya, backend mengirimkan URL atau Snap Token yang dihasilkan

    // Contoh untuk keperluan ini, ganti dengan URL yang sesuai
    return "https://example-payment-url.com"; // Ganti dengan URL yang dikirimkan oleh backend Midtrans
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8CEDA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8CEDA),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Pembayaran",
          style: TextStyle(
            color: Color(0xFFE26D88),
            fontWeight: FontWeight.bold,
            fontSize: 20,
            letterSpacing: 1.2,
          ),
        ),
        iconTheme: const IconThemeData(color: Color(0xFFE26D88)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Ringkasan Pembayaran",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFFE26D88),
              ),
            ),
            const SizedBox(height: 15),
            _paymentSummary(),

            const SizedBox(height: 25),

            const Text(
              "Pilih Metode Pembayaran",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFFE26D88),
              ),
            ),
            const SizedBox(height: 15),
            _paymentMethodOptions(),

            const SizedBox(height: 25),

            _continuePaymentButton(context),
          ],
        ),
      ),
    );
  }

  // ========== Ringkasan Pembayaran ==========
  Widget _paymentSummary() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.pink.withOpacity(0.15),
            blurRadius: 12,
            offset: const Offset(0, 6),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Item yang Dibayar:",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFFE26D88),
            ),
          ),
          SizedBox(height: 8),
          Text(
            "Membership 1 Bulan",
            style: TextStyle(
              fontSize: 15,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 15),
          Text(
            "Total Pembayaran:",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFFE26D88),
            ),
          ),
          SizedBox(height: 8),
          Text(
            "Rp 175.000",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFFE26D88),
            ),
          ),
        ],
      ),
    );
  }

  // ========== Pilihan Metode Pembayaran ==========
  Widget _paymentMethodOptions() {
    return Column(
      children: [
        _paymentMethodItem("Credit/Debit Card", Icons.credit_card),
        const SizedBox(height: 10),
        _paymentMethodItem("Bank Transfer", Icons.account_balance),
        const SizedBox(height: 10),
        _paymentMethodItem("E-Wallet (OVO, GoPay)", Icons.payment),
      ],
    );
  }

  // Metode Pembayaran Individual
  Widget _paymentMethodItem(String title, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.pink.withOpacity(0.15),
            blurRadius: 12,
            offset: const Offset(0, 6),
          )
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFFE26D88), size: 30),
          const SizedBox(width: 16),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFFE26D88),
            ),
          ),
        ],
      ),
    );
  }

  // ========== Tombol Melanjutkan Pembayaran ==========
  Widget _continuePaymentButton(BuildContext context) {
    return GestureDetector(
      onTap: () => startPayment(context), // Menyambungkan dengan backend untuk transaksi
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: const Color(0xFFE26D88),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.pink.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 6),
            )
          ],
        ),
        child: const Center(
          child: Text(
            "Lanjutkan Pembayaran",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
        ),
      ),
    );
  }
}
