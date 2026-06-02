import 'package:flutter/material.dart';
import 'gift_details.dart';
class RecommendationScreen extends StatelessWidget {
  const RecommendationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF9F4F8),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),

          child: Column(
            children: [

              SizedBox(height: 30),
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
              Text(
                "recommendation gift",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 30),

              Expanded(
                child: ListView(
                  children: [

                   _buildGiftCard(context),
                    SizedBox(height: 25),

                    _buildGiftCard(context),
                    SizedBox(height: 25),

                    _buildGiftCard(context),
                    SizedBox(height: 25),

                    _buildGiftCard(context),
                    SizedBox(height: 25),

                    _buildGiftCard(context),

                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

Widget _buildGiftCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(18),

        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),

      child: Row(
        children: [

          Container(
            width: 75,
            height: 75,

            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(10),
            ),
          ),

          SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                Text(
                  "GIFT NAME",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),

                SizedBox(height: 5),

                Text(
                  "price",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),

          ElevatedButton(
  onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => GiftDetailsScreen(),
    ),
  );
},

  style: ElevatedButton.styleFrom(
    backgroundColor: Color(0xFFF4B6C2),

    minimumSize: Size(85, 38),

    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    ),

    elevation: 0,
  ),

  child: Text(
    "Buy It",
    style: TextStyle(
      color: Colors.black,
      fontWeight: FontWeight.bold,
      fontSize: 14,
    ),
  ),
),
        ],
      ),
    );
  }
}
