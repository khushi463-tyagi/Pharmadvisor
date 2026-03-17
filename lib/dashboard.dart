import 'package:flutter/material.dart';
import 'alternativefinderpage.dart';
import 'chatbotpage.dart';
import 'doctorconsultationpage.dart';
import 'druginteractioncheckerpage.dart';
import 'sideeffectspredictorpage.dart';
import 'aboutpage.dart';
import 'feedbackpage.dart';
import 'profilepage.dart';

class dashboard extends StatelessWidget {
  final String userName;

  dashboard({required this.userName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xF49CF6A4), // Background color matching the image
      appBar: AppBar(
        backgroundColor: Color(0xFF0F7008),
        title: Row(
          children: [
            Image.asset(
              'assets/logo.png', // Replace with the path to your logo image
              height: 60, // Adjust the height as needed
            ),
            SizedBox(width: 5), // Space between the logo and the text
            Text(
              'PharmaAdvisor',
              style: TextStyle(
                fontFamily: 'Fredoka',
                fontSize: 28,
                color: Color(0xFF88BC69), // Text color
                fontWeight: FontWeight.bold, // Optional: Make the text bold
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                'Hello, $userName!',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0F7008), // Text color
                  fontFamily: 'Fredoka',
                ),
              ),
            ),
            SizedBox(height: 8),
            Center(
              child: Text(
                'Welcome back to Pharma Advisor.',
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFF0F7008),
                  fontWeight: FontWeight.w700,
                  fontFamily: 'BalooBhaijaan2',
                  // Text color
                ),
              ),
            ),
            SizedBox(height: 24),
            Expanded(
              child: ListView(
                children: [
                  buildDashboardCard(
                    'Alternatives Finder',
                    'Find alternatives to your medicine with fewer side effects.',
                    context,
                    alternativefinderpage(),
                    'assets/4.png', // Image path
                  ),
                 /* buildDashboardCard(
                    'Chatbot',
                    'Check your symptoms and get possible disease predictions.',
                    context,
                    ChatScreen(),
                    'assets/1.png', // Image path
                  ),*/
                  buildDashboardCard(
                    'Doctor Consultation',
                    'Find the right doctor based on your symptoms and specialization needs.',
                    context,
                    DoctorConsultationPage(),
                    'assets/2.png', // Image path
                  ),
             /*     buildDashboardCard(
                    'Drug Interaction Checker',
                    'Check interactions between two different medicines.',
                    context,
                    MedicineInteractionChecker(),
                    'assets/3.png', // Image path
                  ),*/
                  buildDashboardCard(
                    'Side Effects Predictor',
                    'Predict possible side effects of your prescribed medicine.',
                    context,
                    SideEffectsPredictorPage(),
                    'assets/5.png', // Image path
                  ),
                ],
              ),
            ),
            //SizedBox(height: 16),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceAround,
            //   children: [
            //     buildOptionButton(context, 'About', AboutPage()),
            //     // buildOptionButton(context, 'Feedback', FeedbackPage()),
            //     //    buildOptionButton(context, 'Profile', ProfilePage()),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }

  Widget buildDashboardCard(
      String title, String description, BuildContext context, Widget page, String imagePath) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Color(0xFFC1F14D),
              blurRadius: 10,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundImage: AssetImage(imagePath), // Image in a circle
                    radius: 35,
                    backgroundColor: Colors.transparent,
                  ),
                  SizedBox(width: 3),
                  Text(
                    title,
                    style: TextStyle(
                      color: Color(0xFF2C6E59), // Text color
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                      fontFamily: 'BalooBhaijaan2',
                    ),
                  ),
                ],
              ),
              SizedBox(height: 5),
              Text(
                description,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black54,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'BalooBhaijaan2',
                ),
              ),
              SizedBox(height: 8),
              Align(
                alignment: Alignment.center,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => page),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF0F7008), // Button color
                  ),
                  child: Text(
                    'Go',
                    style: TextStyle(
                      color: Color(0xFFFFFFFF), // Text color
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      fontFamily: 'BalooBhaijaan2',
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildOptionButton(BuildContext context, String title, Widget page) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFF0F7008), // Button color
      ),
      child: Text(
        title,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
