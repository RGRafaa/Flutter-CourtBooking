import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prt_24_4_2026/views/home_page.dart';
import 'package:prt_24_4_2026/widgets/button.dart';

class BookSuccess extends StatelessWidget {
  const BookSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: Colors.white,
      appBar: AppBar(
      title: Text(
      'Payment Successful',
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
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey.shade300,
                ),
                child: Icon(Icons.check, size: 70),
              ),
              SizedBox(height: 20),
              Text(
                'Booking Successful',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 24),
              ),
              SizedBox(height: 10),
              Text(
                'Your court has been reserved successfully.',
                style: GoogleFonts.poppins(
                  color: Colors.grey.shade600,
                  fontSize: 15
                ),
              ),
              SizedBox(height: 30),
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
                        "Booking Details",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w700,
                          fontSize: 20,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          const SizedBox(width: 5),
                          Text(
                            "Court Name",
                            style: GoogleFonts.poppins(
                              color: Colors.grey.shade600,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            "Futsal Gono",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10,),
                      Row(
                        children: [
                          const SizedBox(width: 5),
                          Text(
                            "Date",
                            style: GoogleFonts.poppins(
                              color: Colors.grey.shade600,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            "Dec 67",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10,),
                      Row(
                        children: [
                          const SizedBox(width: 5),
                          Text(
                            "Duration",
                            style: GoogleFonts.poppins(
                              color: Colors.grey.shade600,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            "2 Hours",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10,),
                      Row(
                        children: [
                          const SizedBox(width: 5),
                          Text(
                            "Payment Method",
                            style: GoogleFonts.poppins(
                              color: Colors.grey.shade600,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            "Cash Payment",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                      height: 30,
                      child: Center(
                        child: Divider(
                          color: Colors.black,
                          thickness: 1.2,
                          ),
                        ),
                      ),  
                      Row(
                        children: [
                          Text("Total Price",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                          ),
                          const Spacer(),
                          Text("Rp. 50.000",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                SizedBox(height: 20,),
                CustomButton(
                  textButton: "Download Receipt",
                  onPressed: () {
                    
                },
              ),
              SizedBox(height: 15),
              CustomButton(
                textButton: "Back to Home",
                buttonColor: Colors.grey.shade100,
                textColor: Colors.black,
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage()));
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}