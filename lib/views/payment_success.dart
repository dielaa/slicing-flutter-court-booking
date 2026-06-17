import 'package:flutter/material.dart';
import 'package:from_css_color/from_css_color.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sewa_lapangan/views/boarding_page.dart';
import 'package:sewa_lapangan/widgets/button.dart';

class PaymentSuccess extends StatelessWidget {
  const PaymentSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "Payment Success",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        elevation: 2,
        shadowColor: Colors.black,
        surfaceTintColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 50),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.check, size: 50),
                ),
                SizedBox(height: 20),
                Text(
                  "Booking Successful",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Your court has been reserved successful",
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: fromCssColor("#808080"),
                  ),
                ),
                SizedBox(height: 30),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Booking Details",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            "Court Name",
                            style: GoogleFonts.poppins(
                              color: fromCssColor("#4B5563"),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Spacer(),
                          Text(
                            "Backetball Court A",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500,
                              color: fromCssColor("#4B5563"),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            "Date",
                            style: GoogleFonts.poppins(
                              color: fromCssColor("#4B5563"),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Spacer(),
                          Text(
                            "Dec 15",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500,
                              color: fromCssColor("#4B5563"),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            "Duration",
                            style: GoogleFonts.poppins(
                              color: fromCssColor("#4B5563"),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Spacer(),
                          Text(
                            "2 Hour",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500,
                              color: fromCssColor("#4B5563"),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            "Payment Method",
                            style: GoogleFonts.poppins(
                              color: fromCssColor("#4B5563"),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Spacer(),
                          Text(
                            "Cash Payment",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500,
                              color: fromCssColor("#4B5563"),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 20,
                        child: Center(
                          child: Divider(thickness: 1, color: Colors.black),
                        ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            "Total",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Spacer(),
                          Text(
                            "Rp. 55.000",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 30),
                CustomButton(
                  textButton: "Download Receipt",
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => BoardingPage()),
                    );
                  },
                ),
                SizedBox(height: 10),
                CustomButton(
                  textButton: "Back To Home",
                  backgroundColor: Colors.grey,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => BoardingPage()),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
