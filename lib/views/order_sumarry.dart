import 'package:flutter/material.dart';
import 'package:from_css_color/from_css_color.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sewa_lapangan/views/payment_method.dart';
import 'package:sewa_lapangan/widgets/button.dart';

class OrderSumarry extends StatelessWidget {
  const OrderSumarry({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "Order Summary",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        elevation: 2,
        shadowColor: Colors.black,
        surfaceTintColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          child: Column(
            children: [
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
                      "Basketball Court A",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "Indoor || Air Conditioned",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        Icon(Icons.calendar_month_rounded),
                        Text(
                          "Date",
                          style: GoogleFonts.poppins(
                            color: fromCssColor("#4B5563"),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Spacer(),
                        Text(
                          "Monday, 9 July 2026",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            color: fromCssColor("#4B5563"),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 40,
                      child: Center(
                        child: Divider(thickness: 1, color: Colors.black),
                      ),
                    ),
                    Row(
                      children: [
                        Icon(Icons.hourglass_bottom),
                        Text(
                          "Duration",
                          style: GoogleFonts.poppins(
                            color: fromCssColor("#4B5563"),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Spacer(),
                        Text(
                          "2 Hours",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            color: fromCssColor("#4B5563"),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 40,
                      child: Center(
                        child: Divider(thickness: 1, color: Colors.black),
                      ),
                    ),
                    Row(
                      children: [
                        Icon(Icons.discount),
                        Text(
                          "Price per Hour",
                          style: GoogleFonts.poppins(
                            color: fromCssColor("#4B5563"),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Spacer(),
                        Text(
                          "Rp50.000",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            color: fromCssColor("#4B5563"),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 30),
                    Row(
                      children: [
                        Text(
                          "Subtotal (2 hours)",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            color: fromCssColor("#808080 "),
                          ),
                        ),
                        Spacer(),
                        Text(
                          "Rp50.000",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            color: fromCssColor("#808080 "),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                    Row(
                      children: [
                        Text(
                          "Service fee",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            color: fromCssColor("#808080 "),
                          ),
                        ),
                        Spacer(),
                        Text(
                          "Rp5.000",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            color: fromCssColor("#808080 "),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        Text(
                          "Total",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            color: fromCssColor("#4B5563 "),
                          ),
                        ),
                        Spacer(),
                        Text(
                          "Rp55.000",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            color: fromCssColor("#4B5563 "),
                          ),
                        ),
                      ],
                    ),
                  ],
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
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info),
                    SizedBox(width: 10),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Booking Policy",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              color: fromCssColor("#4B5563 "),
                            ),
                          ),
                          Text(
                            "Free cancellation up to 5 hours before your booking time. Equipment rental available on-site",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500,
                              color: fromCssColor("#808080 "),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 180),
              CustomButton(
                textButton: "Choose Payment Method",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => PaymentMethod()),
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
