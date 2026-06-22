import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prt_24_4_2026/widgets/button.dart';
import 'package:prt_24_4_2026/views/home_page.dart';

class OnBoardingPage extends StatelessWidget {
  const OnBoardingPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(
                height: 250,
                width: double.infinity,
                decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.grey, 
                ),
              ),
              SizedBox(height: 10),
              Text('Court Booking',
              style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
              fontSize: 24),
              ),
              SizedBox(height: 10),
              Text("Aplikasi court booking ini dirancang untuk memudahkan pengguna dalam memesan lapangan olahraga — seperti lapangan badminton, tenis, basket, atau futsal — secara cepat dan efisien melalui smartphone. Dengan fitur pencarian lapangan berdasarkan lokasi, ketersediaan jadwal secara real-time, dan proses pembayaran yang terintegrasi, pengguna tidak perlu lagi repot menghubungi pihak venue secara manual.",
              textAlign: TextAlign.center,
              style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 10),
              ),
              SizedBox(height: 10,),
              CustomButton(textButton: "Start",
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const HomePage()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}