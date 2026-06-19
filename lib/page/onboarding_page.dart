import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:slicing_page_class/page/homepage.dart';
import 'package:slicing_page_class/widget/button.dart';

class BoardingPage extends StatelessWidget {
  const BoardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: double.infinity,
                height: 250,
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 114, 113, 107),
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              SizedBox(height: 15),

              Text(
                "Court Booking",
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 10),

              Text(
                "Membuat caption jualan yang menarik memerlukan kombinasi kalimat pembuka (hook) yang kuat, fokus pada manfaat produk, dan ajakan bertindak (CTA) yang jelas. Gunakan bahasa yang sesuai target audiens, tambahkan emoji, dan batasi panjang teks agar tetap padat dan mudah dipahami. Gunakan teknik storytelling atau copywriting persuasif untuk membangun emosi dan urgensi.",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  color: Colors.grey.shade600,
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 20),
              CustomButton(
                nameButton: "Lest Go ",
                onPressedButton: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HomePage()),
                  );
                },
                textButton: '',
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
