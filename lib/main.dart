import 'package:flutter/material.dart';
import 'sign_in_page.dart';  // Import the SignInPage

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pharma Advisor',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: MainPage(),
    );
  }
}

class MainPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/BG1.png'), // Replace with your background image asset path
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          // Centered Content
          Center(
            child: Container(
              padding: EdgeInsets.all(20),
              margin: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color:Color(0xFFF3D88A),
                    blurRadius: 10,
                    offset: Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Logo
                  Image.asset(
                    'assets/logo.png', // Replace with your logo asset path
                    height: 150,
                  ),
                  SizedBox(height: 5),
                  // Welcome Text
                  Text(
                    'Welcome To',
                    style: TextStyle(
                      fontSize: 38,
                      fontFamily: 'LondrinaSolid',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 10),

                  Text(
                    'PharmaAdvisor',
                    style: TextStyle(
                      fontSize: 50,
                      fontFamily: 'LondrinaSolid',
                      color: Color(0xFF087C33),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 10),

                  Text(
                    'Make smarter medication choices with\nComprehensive Analysis from Pharma Advisor',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontFamily: 'BalooBhaijaan2',
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 30),
                  // SignIn/SignUp Button
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SignInPage(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      backgroundColor: Color(0xFF087C33), // Custom background color
                      // Alternatively, you can use a predefined color:
                      // backgroundColor: Colors.green,
                    ),

                    child: Text(
                      'LogIn / SignUp',
                      style: TextStyle(
                          fontFamily: 'BalooBhaijaan2',
                          fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white

                      ),

                    ),
                  ),
                  SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
