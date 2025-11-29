import 'package:flutter/material.dart';
import 'package:membership_gym/pages/akun.dart';
import 'package:membership_gym/pages/beranda.dart';
import 'package:membership_gym/pages/login.dart';
import 'package:membership_gym/pages/payment.dart';
import 'package:membership_gym/pages/promo.dart';
import 'package:membership_gym/pages/card.dart';
import 'package:membership_gym/pages/riwayat.dart';

void main(){
  runApp(const MyWidget());
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My GYM',
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),
        '/login': (context) => const LoginPage(),
        '/beranda': (context) => const BerandaPage(),
        '/promo':(context) => const PromoPage(),
        '/card': (context) => const CardMemberPage(),
        '/riwayat': (context) => const RiwayatPage(),
        '/akun': (context) => const AkunPage(),
        '/payment': (context) => const PaymentPage(),
      },
    );

  }
}