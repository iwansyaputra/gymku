import 'package:flutter/material.dart';

class PromoPage extends StatefulWidget {
  const PromoPage({super.key});

  @override
  State<PromoPage> createState() => _PromoPageState();
}

class _PromoPageState extends State<PromoPage> {
  final TextEditingController _promoController = TextEditingController();
  String? message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8CEDA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFE26D88),
        title: const Text("Promo"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // =============== TITLE ===============
            const Text(
              "Masukkan Kode Promo",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 10),
            Text(
              "Jika kamu memiliki kode promo, masukkan pada kolom di bawah untuk mendapatkan diskon.",
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey.shade700,
              ),
            ),

            const SizedBox(height: 25),

            // =============== TEXT FIELD PROMO ===============
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  )
                ],
              ),
              child: TextField(
                controller: _promoController,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: "Contoh: GYMHEMAT50",
                ),
              ),
            ),

            const SizedBox(height: 20),

            // =============== BUTTON GUNAKAN PROMO ===============
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _cekPromo,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  backgroundColor: const Color(0xFFE26D88),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  "Gunakan Promo",
                  style: TextStyle(fontSize: 17),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // =============== HASIL PROMO ===============
            if (message != null)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: message!.contains("berhasil")
                      ? Colors.green.shade100
                      : Colors.red.shade100,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Icon(
                      message!.contains("berhasil")
                          ? Icons.check_circle
                          : Icons.error,
                      color: message!.contains("berhasil")
                          ? Colors.green
                          : Colors.red,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        message!,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: message!.contains("berhasil")
                              ? Colors.green.shade800
                              : Colors.red.shade800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  // =====================================================
  //  FUNGSI VALIDASI KODE PROMO
  // =====================================================
  void _cekPromo() {
    String kode = _promoController.text.trim();

    if (kode.isEmpty) {
      setState(() {
        message = "Kode promo tidak boleh kosong.";
      });
      return;
    }

    // Contoh validasi promo dummy
    if (kode == "GYMHEMAT50") {
      setState(() {
        message = "Kode promo berhasil digunakan! Anda mendapat diskon 50%.";
      });
    } else {
      setState(() {
        message = "Kode promo tidak valid.";
      });
    }
  }
}
