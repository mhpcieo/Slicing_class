import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:slicing_page_class/page/choose_payment.dart';
import 'package:slicing_page_class/widget/button.dart';

class OrderSummary extends StatelessWidget {
  const OrderSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Order Summary",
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
        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(25),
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
                    "Indor || Air Conditioned",
                    style: GoogleFonts.poppins(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                  SizedBox(height: 15),

                  Row(
                    children: [
                      Icon(Icons.date_range_rounded),
                      SizedBox(width: 5),
                      Text(
                        "Date",
                        style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                      ),

                      Spacer(),

                      Text(
                        "Today,April 20",
                        style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),

                  SizedBox(
                    height: 20,
                    child: Center(child: Divider(color: Colors.black)),
                  ),

                  Row(
                    children: [
                      Icon(Icons.hourglass_bottom),
                      SizedBox(width: 5),
                      Text(
                        "Duration",
                        style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                      ),

                      Spacer(),

                      Text(
                        "2 Hours",
                        style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),

                  SizedBox(
                    height: 20,
                    child: Center(child: Divider(color: Colors.black)),
                  ),

                  Row(
                    children: [
                      Icon(Icons.discount_rounded),
                      SizedBox(width: 5),
                      Text(
                        "Price Per Hours",
                        style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                      ),

                      Spacer(),

                      Text(
                        "Rp. 50.000",
                        style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),

                  SizedBox(
                    height: 30,
                    child: Row(
                      children: [
                        Text(
                          "Subtotal (2 Hours)",
                          style: GoogleFonts.poppins(
                            color: Colors.grey.shade600,
                          ),
                        ),

                        Spacer(),
                        Text("Rp.50.000"),
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        "Service Fee ",
                        style: GoogleFonts.poppins(color: Colors.grey.shade600),
                      ),
                      Spacer(),
                      Text("Rp.6.000"),
                    ],
                  ),

                  SizedBox(height: 20),
                  Row(
                    children: [
                      Text(
                        "Total",
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Spacer(),
                      Text(
                        "Rp.50.000",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.info),
                      SizedBox(width: 5),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Booking Policy",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              "Jualan efektif (copywriting) harus singkat, jelas, dan fokus pada manfaat produk dalam 5 detik pertama. Gunakan kata-kata emosional, urgensi (terbatas/diskon), dan ajakan bertindak (CTA) yang kuat. Contoh",
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            // SizedBox(height: 20),
            Spacer(),
            CustomButton(
              nameButton: "Choose Payment",
              onPressedButton: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PaymentChoose()),
                );
              },
              textButton: '',
              fontColor: Colors.white,
              backColor: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}
