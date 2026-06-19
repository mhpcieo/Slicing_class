import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:slicing_page_class/page/onboarding_page.dart';
import 'package:slicing_page_class/widget/button.dart';

class BookingSucces extends StatelessWidget {
  const BookingSucces({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Icon(Icons.check, size: 50, color: Colors.green),
              ),
              SizedBox(height: 30),
              Text(
                'Booking Successfull',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              Text(
                'Tiki tiki tiki mother tiki dada, tiki tiki tiki tiiii *sigma sound*',
                style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
              ),
              SizedBox(height: 25),
              Container(
                padding: EdgeInsets.all(20),
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.grey.shade100,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Booking Details",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 30),
                    Row(
                      children: [
                        Text(
                          "Court Name",
                          style: GoogleFonts.poppins(color: Colors.grey),
                        ),
                        Spacer(),
                        Text(
                          "Padel Court A",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        Text(
                          "Date",
                          style: GoogleFonts.poppins(color: Colors.grey),
                        ),
                        Spacer(),
                        Text(
                          "Dec 15",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        Text(
                          "Duration",
                          style: GoogleFonts.poppins(color: Colors.grey),
                        ),
                        Spacer(),
                        Text(
                          "3 Hours",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        Text(
                          "Payment Method",
                          style: GoogleFonts.poppins(color: Colors.grey),
                        ),
                        Spacer(),
                        Text(
                          "Cash Payment",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    Divider(thickness: 1, color: Colors.black),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        Text(
                          "Total Price",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Spacer(),
                        Text(
                          "Rp. 80.000",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              CustomButton(
                nameButton: "Habil",
                onPressedButton: () {},
                textButton: "",
                fontColor: Colors.white,
                backColor: Colors.black,
              ),
              SizedBox(height: 10),
              CustomButton(
                textButton: "",
                nameButton: "Back to Home",
                onPressedButton: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => BoardingPage()),
                  );
                },
                fontColor: Colors.black,
                backColor: Colors.white,
              ),
              // CustomButton(
              //   nameButton: "download Accetp",
              //   onPressedButton: () {},
              //   textButton: '',
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
