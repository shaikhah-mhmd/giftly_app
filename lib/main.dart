import 'package:flutter/material.dart';
import 'occasion.dart';
import 'profile.dart';
import 'recommendation.dart';
import 'services/api_service.dart';
import 'login_screen.dart';
void main(){
    runApp(MyApp());
}
  class MyApp extends StatelessWidget{
Widget build(BuildContext context){
return MaterialApp(
                    home: LoginScreen(),
                    debugShowCheckedModeBanner: false,
            );
    }
  }
class MainScreen extends StatefulWidget {

  State<MainScreen> createState() => _MainScreenState();
}
class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
 final TextEditingController nameController =
    TextEditingController();

final TextEditingController ageController =
    TextEditingController();

final TextEditingController budgetController =
    TextEditingController();
String? selectedOccasion;
List<Widget> get _pages => [
  _buildHomePage(),
  OccasionScreen(), 
  ProfileScreen(), 
];

   @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: SafeArea(
         
  child: Container(
    height: 80, 
   margin: EdgeInsets.fromLTRB(10, 0, 10, 0),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(40),
      boxShadow: [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 10,
          offset: Offset(0, 5),
        ),
      ],
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(50),
      child: BottomNavigationBar(
        iconSize: 27,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        backgroundColor: Colors.white,
        elevation: 0,
        selectedItemColor: Colors.lightBlue[80],
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
            items: [
              BottomNavigationBarItem(
                  icon: AnimatedScale(
                  
                   scale: _currentIndex == 0 ? 1.2 : 1.0,
                   duration: Duration(milliseconds: 200),
                   child: Icon(Icons.home),
                   
                  ),
                label: "Home",
               ),
              BottomNavigationBarItem(
                icon: AnimatedScale(
                   scale: _currentIndex == 1 ? 1.2 : 1.0,
                   duration: Duration(milliseconds: 200),
                   child: Icon(Icons.perm_contact_calendar),
                   
                  ),
                label: "occastions",
              ),
              BottomNavigationBarItem(
                icon: AnimatedScale(
                   scale: _currentIndex == 2 ? 1.2 : 1.0,
                   duration: Duration(milliseconds: 200),
                   child: Icon(Icons.account_circle),
                   
                  ),
                label: "Profile",
              ),
            ],
          ),
        ),
      ),
    ), 
    );
    }
Widget _buildHomePage() {
  return SafeArea(
    child: Column(
      children: [
        Padding (
          padding: const EdgeInsets.only(top:20),
          child:Image.asset(
         'lib/assets/Giftlylogo.png',
         height: 100,
      ),),

      Text("Find the perfect gift easily",
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
        textAlign: TextAlign.center,
      ),

      SizedBox(height: 75),
      Expanded(
     child: SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(   
      children:[
      Container(
        padding: EdgeInsets.all(16),
        decoration:BoxDecoration(
          color:Colors.white,
          borderRadius:BorderRadius.circular(20),
          boxShadow:[
            BoxShadow(
              color:Colors.black12,
              blurRadius:10,
              offset:Offset(0, 5),
            ),
          ],
        ),
      
        child:Column(

          children:[
            _buildInputField(
              "Enter your name",
             nameController,
             ),
            SizedBox(height:20),
         

          _buildInputField(
            "Enter your age ",
           ageController,
           ),
          SizedBox(height:20),

          _buildInputField(
            "Enter your budget ",
           budgetController,
           ),
          SizedBox(height:20),


          DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                      
                    hint: Text("What are their interests?"),
value: selectedOccasion,
items: ["Tech", "Home", "Games", "Fitness"]
    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
    .toList(),
                    onChanged: (value) {
                        setState(() {
                           selectedOccasion = value;
                      });
                          },
                    
                  ),
          ],
        ),
      ),

                  SizedBox(height: 50),
                  Padding(
                    padding:const EdgeInsets.symmetric(horizontal:30),
                    child:SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                   onPressed: () async {
  if (nameController.text.isNotEmpty &&
      ageController.text.isNotEmpty &&
      selectedOccasion != null) {
    await ApiService.addRecipient(
      nameController.text,
      ageController.text,
      selectedOccasion!,
    );
  }
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => RecommendationScreen(
        budget: budgetController.text.isEmpty ? null : budgetController.text,
        category: selectedOccasion,
      ),
    ),
  );
},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pink.shade50,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text("Generate Recommendation "),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
 }
 

  Widget _buildInputField(
  String hint,
  TextEditingController controller,
) {
  return TextField(
    controller: controller,

    decoration: InputDecoration(
      hintText: hint,

      filled: true,
      fillColor: Colors.grey[100],

      contentPadding: EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 14,
      ),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    ),
  );
}
}
