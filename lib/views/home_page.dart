import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:prt_24_4_2026/views/package_duration.dart';
import 'package:prt_24_4_2026/widgets/button.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: Colors.white,
    appBar: AppBar(
      title: Text(
      'Sport Courts',
      style: GoogleFonts.poppins(
        fontWeight: FontWeight.w600,
        fontSize: 18,),
      ),
      centerTitle: true,
      automaticallyImplyLeading: false,
      backgroundColor: Colors.white,
      elevation: 2,
      surfaceTintColor: Colors.white,
    ),
      body: Padding(
      padding: EdgeInsets.symmetric(
      vertical: 20,
      horizontal: 30
      ),
      child: ListView.separated(
      itemBuilder: (context, index) {
        return Card(
          shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
          ),
          elevation: 2,
          child: Column(
            children: [
              Container(
              height: 160,
              width: double.infinity,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(25)
                ),
                color: Colors.grey,
              ),
            ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text('Futsal Court A',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 16
                          ),
                        ),
                        Spacer(), //ngasih jarak yang diabisin, beda sama sizebox yang diberi angka
                        Icon(Icons.star, color: Colors.orange,),
                        Text('4.8',
                        style: GoogleFonts.poppins(
                          
                          ),
                        ),
                      ],
                    ),
                    Text('Indoor || Jedar Jedor',
                    style: GoogleFonts.poppins(
                      color: Colors.grey.shade600,
                      fontSize: 12,
                      ),
                    ),
                    SizedBox(height: 10,),
                    Row(
                      children: [
                        Text(
                          "Rp. 50.000/Hour",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontSize: 16
                          ),
                        ),
                        Spacer(),
                        CustomButton(
                          textButton: "Select", 
                          onPressed: () {
                            Navigator.push(context,
                            MaterialPageRoute(builder: (context) => const PackageDuration()),);
                          },
                          heightButton: 30,
                          widthButton: 120
                          ),
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
        );
      },
      separatorBuilder: (context, index) {
        return SizedBox(height: 12,);
      }, //alat untuk memisahkan listview seperti spasi.
      itemCount: 5),
      ),
    );
  }
}