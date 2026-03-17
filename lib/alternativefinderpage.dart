import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class alternativefinderpage extends StatefulWidget {
  @override
  _alternativefinderpageState createState() => _alternativefinderpageState ();
}

class _alternativefinderpageState  extends State<alternativefinderpage> {
  final TextEditingController medicineController = TextEditingController();
  final TextEditingController sideEffectController = TextEditingController();

  List<String> alternatives = [];
  bool isLoading = false;

  Future<void> fetchAlternatives(String medicineName, String sideEffect) async {
    final url = Uri.parse('http://192.168.201.125:5000/api/predict_alternative');

    setState(() {
      isLoading = true;
    });

    try {
      final response = await http.post(
        url,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode(<String, String>{
          'medicine_name': medicineName,
          'side_effect': sideEffect,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        final List<String> alternativesList = (data['alternatives'] as String)
            .split(', ')
            .map((alt) => alt.trim())
            .toList();

        setState(() {
          alternatives = alternativesList;
        });
      } else {
        print('Failed to get alternatives: ${response.statusCode}');
        setState(() {
          alternatives = [];
        });
      }
    } catch (e) {
      print('Error: $e');
      setState(() {
        alternatives = [];
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  void resetFields() {
    setState(() {
      medicineController.clear();
      sideEffectController.clear();
      alternatives = [];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF0F7008),
        title: Row(
          children: [
            Image.asset(
              'assets/logo.png',
              height: 60,
            ),
            SizedBox(width: 5),
            Text(
              'PharmaAdvisor',
              style: TextStyle(
                fontFamily: 'Fredoka',
                fontSize: 28,
                color: Color(0xFF88BC69),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      backgroundColor: Color(0xF49CF6A4),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.1,
            ), // Optional padding to center vertically

            Center(
              child: Container(
                padding: EdgeInsets.all(20.0),
                margin: EdgeInsets.symmetric(horizontal: 20.0),
                width: MediaQuery.of(context).size.width * 0.9,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10.0),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xFFF3D88A),
                      spreadRadius: 2,
                      blurRadius: 7,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundImage: AssetImage('assets/4.png'),
                          radius: 40,
                          backgroundColor: Colors.transparent,
                        ),
                        SizedBox(width: 30),
                        Text(
                          'Alternatives\nFinder',
                          style: TextStyle(
                            fontSize: 30.0,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF055D23),
                            fontFamily: 'Fredoka',
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.0),
                    TextField(
                      controller: medicineController,
                      decoration: InputDecoration(
                        labelText: 'Enter Medicine Name',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        filled: true,
                        fillColor: Color(0xFCE6FFE9),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 15.0, horizontal: 20.0),
                      ),
                      style: TextStyle(
                        fontSize: 20.0,
                        fontFamily: 'BalooBhaijaan2',
                        color: Color(0xF2000000),
                      ),
                    ),
                    SizedBox(height: 20.0),
                    TextField(
                      controller: sideEffectController,
                      decoration: InputDecoration(
                        labelText: 'Enter Side Effect',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        filled: true,
                        fillColor: Color(0xFCE6FFE9),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 15.0, horizontal: 20.0),
                      ),
                      style: TextStyle(
                        fontSize: 16.0,
                        fontFamily: 'BalooBhaijaan2',
                        color: Color(0xF2000000),
                      ),
                    ),
                    SizedBox(height: 25.0),
                    TextField(
                      decoration: InputDecoration(
                        labelText: 'Enter Disease Name',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        filled: true,
                        fillColor: Color(0xFCE6FFE9),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 15.0, horizontal: 20.0),
                      ),
                      style: TextStyle(
                        fontSize: 16.0,
                        fontFamily: 'BalooBhaijaan2',
                        color: Color(0xF2000000),
                      ),
                    ),
                    SizedBox(height: 25.0),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton(
                          onPressed: isLoading
                              ? null
                              : () {
                            fetchAlternatives(
                              medicineController.text,
                              sideEffectController.text,
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF06752B),
                            padding: EdgeInsets.symmetric(
                                vertical: 12.0, horizontal: 50.0),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15.0),
                            ),
                            textStyle: TextStyle(
                              fontSize: 18.0,
                              fontWeight: FontWeight.bold,
                              color: Color(0xffffffff),
                              fontFamily: 'BalooBhaijaan2',
                            ),
                            minimumSize: Size(200, 50),
                          ),
                          child: Text(
                            isLoading ? 'Generating...' : 'Find Alternatives',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'BalooBhaijaan2',
                              color: Color(0xFFFFFFFF),
                            ),
                          ),
                        ),
                        SizedBox(height: 20.0),
                        ElevatedButton(
                          onPressed: resetFields,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.redAccent,
                            padding: EdgeInsets.symmetric(
                                vertical: 12.0, horizontal: 50.0),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15.0),
                            ),
                            textStyle: TextStyle(
                              fontSize: 18.0,
                              fontWeight: FontWeight.bold,
                              color: Color(0xffffffff),
                              fontFamily: 'BalooBhaijaan2',
                            ),
                            minimumSize: Size(200, 50),
                          ),
                          child: Text(
                            'Reset',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'BalooBhaijaan2',
                              color: Color(0xFFFFFFFF),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    if (alternatives.isNotEmpty)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Alternatives:',
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'BalooBhaijaan2',
                              color: Color(0xFF0F7008),
                            ),
                          ),
                          SizedBox(height: 10.0),
                          ...alternatives.map(
                                (alt) => Card(
                              color: Colors.teal[50],
                              elevation: 3,
                              margin: EdgeInsets.symmetric(vertical: 5.0),
                              child: ListTile(
                                title: Text(
                                  alt,
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontFamily: 'BalooBhaijaan2',
                                    color: Color(0xF2000000),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                leading: Icon(
                                  Icons.medical_services,
                                  color: Color(0xFF0F7008),
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: 20),
                          Container(
                            padding: EdgeInsets.all(10.0),
                            color: Color(0x44064607),
                            child: Text(
                              '2024 Pharma Advisor, All Rights Reserved.\nDisclaimer: Result may vary from person to person, please consult your doctor for any health concerns.',
                              style: TextStyle(
                                fontSize: 14.0,
                                color: Colors.black54,
                                fontFamily: 'BalooBhaijaan2',
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),

                        ],
                      ),
                  ],
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: alternativefinderpage(),
  ));
}
