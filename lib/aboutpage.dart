import 'package:flutter/material.dart';

class AboutPage extends StatefulWidget {
  @override
  _AboutPageState createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  int _slideIndex = 0;

  final List<Map<String, String>> slides = [
    {
      'img': 'assets/Finder.jpg',
      'alt': 'Medicine Alternative Finder Image',
      'link': '/medicine-alternatives',
      'title': 'Medicine Alternative Finder',
      'text':
      "Our alternative medicine finder analyzes the medications you're currently taking and the side effects you're experiencing. It provides personalized recommendations for alternative treatments that minimize adverse effects while addressing your health needs. This tool helps you make informed choices for better and safer medical solutions.",
    },
    {
      'img': 'assets/doctor.jpeg',
      'alt': 'Doctor Consultation Image',
      'link': '/doctor-consultation',
      'title': 'Doctor Consultation',
      'text':
      "Our Doctor Consultation feature enables users to connect with healthcare professionals for personalized medical advice. Premium users enjoy the added benefit of discounts on consultations. It ensures timely and expert guidance based on individual health concerns. This option aims to enhance user care by integrating professional consultations seamlessly into the health management process.",
    },
    {
      'img': 'assets/Chatbot.png',
      'alt': 'Medical Chatbot Image',
      'link': '/another-feature',
      'title': 'Medical Chatbot',
      'text':
      "Our chatbot intelligently analyzes user-reported symptoms to diagnose potential diseases. It offers detailed information on each disease, including its description, common precautions, and preventive measures. This interactive tool aims to provide users with quick and accurate health insights to better manage their well-being. Use me to vanish your queries :)",
    },
    {
      'img': 'assets/side.jpeg',
      'alt': 'Side Effect Analyzer Image',
      'link': '/another-feature',
      'title': 'Side Effect',
      'text':
      "Our Doctor Consultation feature enables users to connect with healthcare professionals for personalized medical advice. Premium users enjoy the added benefit of discounts on consultations. It ensures timely and expert guidance based on individual health concerns. This option aims to enhance user care by integrating professional consultations seamlessly into the health management process.",
    },
    {
      'img': 'assets/ddi.jpeg',
      'alt': 'Drug Interaction Checker Image',
      'link': '/another-feature',
      'title': 'Drug Interaction Checker',
      'text':
      "Our Doctor Consultation feature enables users to connect with healthcare professionals for personalized medical advice. Premium users enjoy the added benefit of discounts on consultations. It ensures timely and expert guidance based on individual health concerns. This option aims to enhance user care by integrating professional consultations seamlessly into the health management process.",
    },
  ];

  void _showSlides(int n) {
    setState(() {
      if (n >= slides.length) {
        _slideIndex = 0;
      } else if (n < 0) {
        _slideIndex = slides.length - 1;
      } else {
        _slideIndex = n;
      }
    });
  }

  @override
  void initState() {
    super.initState();
    // Auto-slide every 5 seconds
    Future.delayed(Duration(seconds: 5), _autoSlide);
  }

  void _autoSlide() {
    if (mounted) {
      _showSlides(_slideIndex + 1);
      Future.delayed(Duration(seconds: 5), _autoSlide);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xF49CF6A4),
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
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildMissionVisionSection(),
            _buildSlideshowSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildMissionVisionSection() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              'Our Mission',
              style: TextStyle(
                fontFamily: 'Fredoka',
                fontSize: 28,
                color: Color(0xFF0F7008),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height:5),
          Text(
            '“To deliver personalized, effective alternative medicine solutions that transform your health journey.”',
            style: TextStyle(
              fontFamily: 'BalooBhaijaan2',
              fontSize: 20,
              color: Color(0xF2000000),
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height:10),
          Center(
            child: Text(
              'Our Vision',
              style: TextStyle(
                fontFamily: 'Fredoka',
                fontSize: 28,
                color: Color(0xFF0F7008),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 5),
          Text(
            '“Dreaming of a breakthrough where every health issue is met with an ideal, customized solution seamlessly.”',
            style: TextStyle(
              fontFamily: 'BalooBhaijaan2',
              fontSize: 20,
              color: Color(0xF2000000),
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSlideshowSection() {
    return Padding(
      padding: const EdgeInsets.all(16.0), // Add padding around the box
      child: Column(
        children: [
          // Container wrapping image and text
          Container(
            decoration: BoxDecoration(
              color: Colors.white, // Background color of the box
              borderRadius: BorderRadius.circular(10), // Rounded corners
          boxShadow: [
          BoxShadow(
          color: Color(0xFFF3D88A),
            spreadRadius: 2,
           blurRadius: 7,
            offset: Offset(0, 3),
            ),],
            ),
            child: Column(mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Slide Image
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(10)), // Rounded top corners for the image
                  child: Image.asset(
                    slides[_slideIndex]['img']!,
                    fit: BoxFit.cover,
                    height: 250, // Adjust the height as needed
                    width: double.infinity, // Make the image fill the width of the container
                  ),
                ),
                // Slide Text
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          slides[_slideIndex]['title']!,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,fontFamily: 'Fredoka',
                          ),
                        ),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            icon: Icon(Icons.arrow_back, color: Colors.black),
                            onPressed: () => _showSlides(_slideIndex - 1),
                          ),
                          IconButton(
                            icon: Icon(Icons.arrow_forward, color: Colors.black),
                            onPressed: () => _showSlides(_slideIndex + 1),
                          ),
                        ],
                      ),
                      Text(
                        slides[_slideIndex]['text']!,
                        style: TextStyle(color: Colors.black, fontSize: 16,  fontFamily: 'BalooBhaijaan2',),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

        ],
      ),
    );
  }


}
