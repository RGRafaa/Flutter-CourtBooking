import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prt_24_4_2026/views/order_summary.dart';

class PackageDuration extends StatelessWidget {
  const PackageDuration({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
      title: Text(
      'Package Duration',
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
      padding: const EdgeInsets.symmetric(
        vertical: 20,
        horizontal: 30
      ),
      child: ListView.separated(
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              Navigator.push(context,
              MaterialPageRoute(builder: (context) => const OrderSummary()));
            },
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.white,
                  width: 1.5
                ),
                borderRadius: BorderRadius.circular(20)
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text("1 Hour",
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey.shade600
                      ),),
                      Spacer(),
                      Text("Rp. 50.000/Hour",
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey.shade600
                      ),),
                    ],
                  ),
                  SizedBox(height: 5),
                  Row(
                    children: [
                      Text("Perfect For Training",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.grey.shade600,
                      ),),
                      Spacer(),
                      Text("Per Session",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 12,
                      ),),
                    ],
                  )
                ],
              ),
            ),
          );
        },
        separatorBuilder: ((context, index) {
          return SizedBox(
            height: 12,
          );
        }),
        itemCount: 3,
        ),
      ),
    );
  }
}