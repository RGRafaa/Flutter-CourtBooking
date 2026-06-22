import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prt_24_4_2026/views/payment_qris.dart';
import 'package:prt_24_4_2026/views/success_page.dart';

class PaymentMethod extends StatelessWidget {
  const PaymentMethod({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
      title: Text(
      'Payment Method',
      style: GoogleFonts.poppins(
        fontWeight: FontWeight.w600,
        fontSize: 18,),
      ),
      centerTitle: true,
      backgroundColor: Colors.white,
      elevation: 2,
      surfaceTintColor: Colors.white,
    ),
    body: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Choose Payment",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: 18
              ),
            ),
            SizedBox(height: 10,),
            Text("Select your preferred payment method",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade600,
              ),
            ),
            SizedBox(height: 25,),
            InkWell(
              onTap: () {
                Navigator.push(context,
                MaterialPageRoute(builder: (context) => const BookSuccess()));
              },
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.grey.shade600
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.grey.shade100
                          ),
                          child: Center(
                            child: Icon(
                              Icons.wallet,
                              size: 28,
                            ),
                          ),
                        ),
                        SizedBox(width: 10,),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Pay On Location",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                fontSize: 16
                              ),
                            ),
                            Text(
                              "Cash Payment",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                color: Colors.grey,
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20,
                        child: Divider(),),
                        Text("Pay with cash when you arrive at the location",
                        style: GoogleFonts.poppins(
                          color: Colors.grey,
                          fontSize: 12
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 25,),
            InkWell(
              onTap: () {
                Navigator.push(context,
                MaterialPageRoute(
                builder: (context) => const PaymentQris()));
              },
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.grey.shade600
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.grey.shade100
                          ),
                          child: Center(
                            child: Icon(
                              Icons.qr_code,
                              size: 28,
                            ),
                          ),
                        ),
                        SizedBox(width: 10,),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Pay with QRIS",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                fontSize: 16
                              ),
                            ),
                            Text(
                              "Digital payment",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                color: Colors.grey,
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20,
                        child: Divider(),),
                        Text("Scan QRCode instantly with your e-wallet",
                        style: GoogleFonts.poppins(
                          color: Colors.grey,
                          fontSize: 12
                      ),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 30,),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  color: Colors.grey.shade50,
                ),
                child: Row(
                  children: <Widget>[
                    const Icon(Icons.info),
                    const SizedBox(width: 5,),
                    Expanded( //Widget yang digunakan untuk mengisi ruang kosong
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Booking Policy',
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            "Free Cancellation Policy For Only 5 Hours",
                            style: GoogleFonts.poppins(
                              color: Colors.grey,
                          ),
                        )                           
                      ],
                    )
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    ),
    );
  }
}