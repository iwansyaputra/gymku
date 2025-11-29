import 'package:flutter/material.dart';

class RiwayatPage extends StatelessWidget {
  const RiwayatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8CEDA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFF8CEDA),
        centerTitle: true,
        title: const Text(
          "Riwayat Transaksi",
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
        padding: const EdgeInsets.all(16),
        child: _buildRiwayatList(),
      ),
    );
  }

  Widget _buildRiwayatList() {
    // Dummy data — nanti bisa diganti data asli
    final List<Map<String, String>> riwayat = [
      {
        "tanggal": "12 Januari 2025",
        "nama": "Member 1 Bulan",
        "harga": "Rp 175.000",
      },
      {
        "tanggal": "12 Desember 2024",
        "nama": "Member 1 Bulan",
        "harga": "Rp 175.000",
      },
      {
        "tanggal": "12 November 2024",
        "nama": "Member 1 Bulan",
        "harga": "Rp 175.000",
      },
    ];

    return ListView.builder(
      itemCount: riwayat.length,
      itemBuilder: (context, index) {
        return _buildRiwayatCard(
          riwayat[index]["tanggal"]!,
          riwayat[index]["nama"]!,
          riwayat[index]["harga"]!,
        );
      },
    );
  }

  Widget _buildRiwayatCard(String tanggal, String nama, String harga) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.white, Color(0xFFFFF0F5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.pink.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFE26D88),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.history,
              color: Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nama,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFE26D88),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  tanggal,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
          Text(
            harga,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Color(0xFFE26D88),
            ),
          ),
        ],
      ),
    );
  }
}
