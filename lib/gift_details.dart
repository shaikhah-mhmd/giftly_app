import 'package:flutter/material.dart';
class GiftDetailsScreen extends StatelessWidget {
  const GiftDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF9F4F8),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
            
          child: Column(
            children: [
                Align(
  alignment: Alignment.centerLeft,

  child: IconButton(
    onPressed: () {
      Navigator.pop(context);
    },

    icon: Icon(
      Icons.arrow_back_ios,
      size: 28,
    ),
  ),
),
              SizedBox(height: 30),

              Text(
                "Gift Details",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 40),

              Container(
                height: 220,
                width: double.infinity,

                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(20),
                ),
              ),

              SizedBox(height: 20),

              Align(
                alignment: Alignment.centerLeft,

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      "Gift Name",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 5),
                    Text(
                      "250 SAR",
                      style: TextStyle(
                        fontSize: 22,
                        color: Colors.grey,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 30),

              Text(
                "About + details about the gift",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black54,
                ),
                textAlign: TextAlign.center,
              ),

              Spacer(),

              SizedBox(
                width: 250,
                height: 60,

                child: ElevatedButton(
                  onPressed: () {},

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFF4B6C2),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),

                    elevation: 5,
                  ),

                  child: Text(
                    "Buy Now",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
