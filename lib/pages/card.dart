import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CardMemberPage extends StatelessWidget {
  const CardMemberPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8CEDA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFF8CEDA),
        centerTitle: true,
        title: const Text(
          "Card Member",
          style: TextStyle(
            color: Color(0xFFE26D88),
            fontWeight: FontWeight.bold,
            fontSize: 20,
            letterSpacing: 1.3,
          ),
        ),
        iconTheme: const IconThemeData(color: Color(0xFFE26D88)),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: _buildMemberCard(),
      ),
    );
  }

  Widget _buildMemberCard() {
    /// DATA MEMBER
    const String nama = "Budi Santoso";
    const String email = "budi@example.com";
    const String telepon = "08123456789";
    const String idMember = "IDM-889232";
    const String gender = "Laki-laki";
    const String alamat = "Jl. Melati No. 12, Surabaya";

    /// TANGGAL LAHIR
    DateTime tanggalLahir = DateTime(1999, 4, 12); // contoh
    String tglLahirFormatted = DateFormat("dd MMMM yyyy").format(tanggalLahir);

    /// HITUNG UMUR
    int umur = DateTime.now().year - tanggalLahir.year;
    if (DateTime.now().month < tanggalLahir.month ||
        (DateTime.now().month == tanggalLahir.month &&
            DateTime.now().day < tanggalLahir.day)) {
      umur--;
    }

    /// SISA MASA AKTIF DALAM HARI
    int sisaHari = 15;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.white, Color(0xFFFFF1F6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: Colors.pink.withOpacity(0.18),
            blurRadius: 25,
            offset: const Offset(0, 8),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 48,
            backgroundColor: const Color(0xFFE26D88),
            child: const Icon(Icons.person, color: Colors.white, size: 55),
          ),

          const SizedBox(height: 16),

          Text(
            nama,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFFE26D88),
            ),
          ),

          const SizedBox(height: 4),

          const Text(
            "Premium Member",
            style: TextStyle(
              fontSize: 15,
              color: Colors.black54,
              fontStyle: FontStyle.italic,
            ),
          ),

          const SizedBox(height: 22),
          const Divider(thickness: .9, color: Color(0xFFE26D88)),
          const SizedBox(height: 18),

          // ===== MASA AKTIF =====
          _masaAktifBox(sisaHari),

          const SizedBox(height: 20),
          const Divider(thickness: 1, color: Color(0xFFE26D88)),
          const SizedBox(height: 14),

          // ===== INFORMASI DETAIL =====
          _infoRow(Icons.credit_card, "ID Member", idMember),
          _infoRow(Icons.phone, "Nomor Telepon", telepon),
          _infoRow(Icons.email, "Email", email),
          _infoRow(Icons.male, "Jenis Kelamin", gender),

          // ===== TANGGAL LAHIR (BARU) =====
          _infoRow(Icons.cake, "Tanggal Lahir", tglLahirFormatted),

          // ===== UMUR (BARU) =====
          _infoRow(Icons.timeline, "Umur", "$umur Tahun"),

          _infoRow(Icons.home, "Alamat", alamat),

          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _masaAktifBox(int sisaHari) {
    String warning = "";
    if (sisaHari <= 7) {
      warning = "⚠ Masa aktif hampir habis!";
    }

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFFFE6EE),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE26D88), width: 1),
      ),
      child: Column(
        children: [
          const Text(
            "Masa Aktif Member",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xFFE26D88),
            ),
          ),

          const SizedBox(height: 6),

          Text(
            "Sisa $sisaHari Hari",
            style: const TextStyle(
              fontSize: 18,
              color: Colors.black87,
              fontWeight: FontWeight.bold,
            ),
          ),

          if (warning.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              warning,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.red,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFFE26D88), size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: Color(0xFFE26D88),
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
