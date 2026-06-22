import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prt_24_4_2026/views/payment_method.dart';
import 'package:prt_24_4_2026/widgets/button.dart';

class OrderSummary extends StatelessWidget {
  const OrderSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Order Summary",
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
          horizontal: 30,
          vertical: 20),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  color: Colors.grey.shade50,
                ),
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Futsal Court A",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      "Indoor || Air Conditioned",
                      style: GoogleFonts.poppins(
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        const Icon(Icons.date_range_sharp),
                        const SizedBox(width: 5),
                        Text(
                          "Date",
                          style: GoogleFonts.poppins(
                            color: Colors.grey.shade700,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          "4 May",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                      child: Center(
                        child: Divider(
                          color: Colors.black,
                          thickness: 1.2,
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.hourglass_bottom),
                        const SizedBox(width: 5),
                        Text(
                          "Duration",
                          style: GoogleFonts.poppins(
                            color: Colors.grey.shade700,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          "1 Hours",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                      child: Center(
                        child: Divider(
                          color: Colors.black,
                          thickness: 1.2,
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.discount),
                        const SizedBox(width: 5),
                        Text(
                          "Price per Hour",
                          style: GoogleFonts.poppins(
                            color: Colors.grey.shade700,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          "Rp. 50.000",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20,),
                    Row(
                      children: [
                        Text("Subtotal (1 hour)",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                          color: Colors.grey.shade700,
                        ),
                        ),
                        const Spacer(),
                        Text("Rp. 50.000",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                          color: Colors.grey.shade700,
                        ),
                        ),

                      ],
                    ),
                    const SizedBox(height: 5,),
                    Row(
                      children: [
                        Text("Service Fee",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                          color: Colors.grey.shade700,
                        ),
                        ),
                        const Spacer(),
                        Text("Rp. 5.000",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                          color: Colors.grey.shade700,
                        ),
                        ),

                      ],
                    ),
                    const SizedBox(height: 10,),
                    Row(
                      children: [
                        Text("Total",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                        ),
                        const Spacer(),
                        Text("Rp. 50.000",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(height: 20,),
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
              const Spacer(),
              CustomButton(
                textButton: "Choose Payment Method",
                onPressed: () {
                  Navigator.push(context,
                  MaterialPageRoute(
                  builder: (context) => const PaymentMethod()
                ));
              },
            )
          ],
        )
      ),
    );
  }
}