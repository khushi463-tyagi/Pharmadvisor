import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dashboard.dart';
import 'signup.dart';  // Import the signup page

class SignInPage extends StatelessWidget {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
      backgroundColor: Color(0xFFB6E79C),
      body: Center(
        child: SingleChildScrollView(
          child: Column(

            children: [
              Image.asset(
                'assets/login3.png', // Replace with the path to your image
                height: 350, // Adjust the height as needed
              ),

              Text(
                'Login',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Fredoka',
                  color: Color(0xF2000000),
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: _usernameController,
                  style: TextStyle(
                    color: Color(0xF2494949),// Text color
                    fontWeight: FontWeight.bold,
                    fontFamily: 'BalooBhaijaan2',
                  ),
                  decoration: InputDecoration(
                    labelText: 'Username',
                    labelStyle: TextStyle(
                      fontFamily: 'BalooBhaijaan2',
                      color: Color(0xF29620B7),// Label text color
                      fontSize: 18, // Increase font size
                      fontWeight: FontWeight.w500, // Medium weight
                    ),
                    prefixIcon: Icon(
                      Icons.person, // Add an icon before the text
                      color: Color(0xF2000000), // Icon color
                    ),
                    filled: true, // Fill the background
                    fillColor: Colors.brown[50], // Light brown background color
                    contentPadding: EdgeInsets.symmetric(vertical: 15.0, horizontal: 20.0), // Add padding
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.0), // Rounded corners
                      borderSide: BorderSide(color: Color(0xEA732869)!), // Border color when not focused
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.0), // Keep rounded corners
                      borderSide: BorderSide(
                          color: Color(0xFF0F7008),
                          width: 2.0), // Red border when focused
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: _passwordController,
                  obscureText: true,
                  style: TextStyle(
                    color: Color(0xF2494949), // Text color
                    fontWeight: FontWeight.bold,
                    fontFamily: 'BalooBhaijaan2',
                  ),
                  decoration: InputDecoration(
                    labelText: 'Password',
                    labelStyle: TextStyle(
                      fontFamily: 'BalooBhaijaan2',
                      color: Color(0xF29620B7), // Label text color
                      fontSize: 18, // Increase font size
                      fontWeight: FontWeight.w500, // Medium weight
                    ),
                    prefixIcon: Icon(
                      Icons.lock, // Add an icon before the text
                      color: Color(0xF2000000), // Icon color
                    ),
                    filled: true, // Fill the background
                    fillColor: Colors.brown[50], // Light brown background color
                    contentPadding: EdgeInsets.symmetric(vertical: 15.0, horizontal: 20.0), // Add padding
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.0), // Rounded corners
                      borderSide: BorderSide(color: Color(0xEA732869)!), // Border color when not focused
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.0), // Keep rounded corners
                      borderSide: BorderSide(
                          color: Color(0xFF0F7008),
                          width: 2.0), // Green border when focused
                    ),
                  ),
                ),
              ),

              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  _login(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF0F7008), // Button color
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15), // Padding
                ),
                child: Text(
                  'Login',
                  style: TextStyle(
                    color: Color(0xFFFFFFFF),// Text color
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                    fontFamily: 'BalooBhaijaan2',),
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account?",
                  style: TextStyle(
                    color: Color(0xF2000000),// Text color
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                    fontFamily: 'BalooBhaijaan2',
                  ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignUpPage()),
                      );
                    },
                    child: Text(
                      'Sign up',
                      style: TextStyle(
                        color: Color(0xFF0F7008),// Text color
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                        fontFamily: 'BalooBhaijaan2',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _login(BuildContext context) async {
    String username = _usernameController.text;
    String password = _passwordController.text;

    try {
      var response = await loginUser(username, password);
      if (response != null) {
        var jsonResponse = jsonDecode(response);
        if (jsonResponse['status'] == 'success') {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(jsonResponse['message'])),
          );
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => dashboard(userName: username)),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(jsonResponse['message'])),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Unexpected response from server.')),
        );
      }
    } catch (e) {
      print('Error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('An error occurred. Please try again.')),
      );
    }
  }

  Future<String> loginUser(String username, String password) async {
    String url = 'http://192.168.201.125/myapp/login.php';

    final response = await http.post(
      Uri.parse(url),
      body: {
        'username': username,
        'password': password,
      },
    );

    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception('Failed to login');
    }
  }
}
