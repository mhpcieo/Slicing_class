import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:slicing_page_class/page/booking_succes.dart';
import 'package:slicing_page_class/widget/button.dart';

class BuyPayment extends StatelessWidget {
  const BuyPayment({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "QRIS Payment",
          style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 2,
        shadowColor: Colors.black,
        surfaceTintColor: Colors.white,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, size: 28),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(vertical: 20),
        child: Center(
          child: Column(
            children: [
              Text(
                "Payment Amount",
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),

              Text(
                "Rp 125.000",
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 30),
              Container(
                width: 300,
                padding: EdgeInsets.all(15),

                height: 300,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,

                  borderRadius: BorderRadius.circular(15),
                  image: DecorationImage(
                    image: AssetImage("assets/images/images.png"),

                    // fit: BoxFit.contain, // ukuran asli gambar
                  ),
                ),
              ),
              SizedBox(height: 20),
              Text(
                "Scan to Pay",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),

              SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Your paymnet method can't be changed after completing the order Scan the QR code to enjoy fast, secure, and hassle-free cashless payments with all supported e-wallets and mobile banking apps.",
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              CustomButton(
                nameButton: "Choose Payment",
                onPressedButton: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => BookingSucces()),
                  );
                }, textButton: '',
                fontColor: Colors.black,
                backColor: Colors.blue,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
