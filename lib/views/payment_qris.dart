import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prt_24_4_2026/widgets/button.dart';
import 'package:prt_24_4_2026/views/success_page.dart';

class PaymentQris extends StatelessWidget {
  const PaymentQris({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Payment with QRIS",
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w600,
          fontSize: 18),
          ),
          centerTitle: true,
          // automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          elevation: 2,
          surfaceTintColor: Colors.white,
      ),
      body: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 30,),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Payment Amount",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 18),
              ),
              Text("Rp. 55.000",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 20),
              ),
              SizedBox(height: 20,),
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.grey.shade300
                ),
                child: Icon(Icons.qr_code, size: 200,)
              ),
              SizedBox(height: 20,),
              Text("Scan QRIS",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                ),
              ),
              Text(
                "Scan your camera at the QR code", 
                style: GoogleFonts.poppins(
                  color: Colors.grey.shade500,
                ),
              ),
              Text("Untuk melakukan pembayaran, buka aplikasi e-wallet atau mobile banking Anda, pilih fitur Scan QR, lalu arahkan ke kode QR yang tersedia. Pastikan nominal sudah sesuai sebelum mengkonfirmasi pembayaran.",
              style: GoogleFonts.poppins(
              color: Colors.grey.shade600,),
              textAlign: TextAlign.center,
              ),
              SizedBox(height: 20,),
              CustomButton(
              textButton: "I have paid",
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: ((context) => const BookSuccess())
                ));
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}