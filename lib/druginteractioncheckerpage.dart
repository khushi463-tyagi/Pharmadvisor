import 'dart:io';
import 'package:flutter/material.dart';
import 'package:csv/csv.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/services.dart' show rootBundle;

class MedicineInteractionChecker extends StatefulWidget {
  @override
  _MedicineInteractionCheckerState createState() =>
      _MedicineInteractionCheckerState();
}

class _MedicineInteractionCheckerState
    extends State<MedicineInteractionChecker> {
  TextEditingController medicine1Controller = TextEditingController();
  TextEditingController medicine2Controller = TextEditingController();
  String interactionResult = '';
  String explanationResult = '';

  List<List<dynamic>> csvData = [];

  @override
  void initState() {
    super.initState();
    loadCsvData();
  }

  Future<void> loadCsvData() async {
    final csvContent =
    await rootBundle.loadString('assets/drug_interactions.csv');
    List<List<dynamic>> csvTable = const CsvToListConverter().convert(csvContent);
    setState(() {
      csvData = csvTable;
    });
  }

  void checkInteraction() {
    String med1 = medicine1Controller.text.trim().toLowerCase();
    String med2 = medicine2Controller.text.trim().toLowerCase();

    for (var row in csvData) {
      if ((row[0].toLowerCase() == med1 && row[1].toLowerCase() == med2) ||
          (row[0].toLowerCase() == med2 && row[1].toLowerCase() == med1)) {
        setState(() {
          interactionResult = "${row[2]}";
          explanationResult = "${row[3]}";
        });
        return;
      }
    }

    setState(() {
      interactionResult = "No known interaction found between $med1 and $med2.";
      explanationResult = "";
    });
  }

  void resetFields() {
    setState(() {
      medicine1Controller.clear();
      medicine2Controller.clear();
      interactionResult = '';
      explanationResult = '';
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
              'assets/logo.png', // Replace with the path to your logo image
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
      body: Center(
        child: SingleChildScrollView( // Add a scroll view in case of overflow
          child: Container(
            padding: EdgeInsets.all(20.0),
            margin: EdgeInsets.symmetric(horizontal: 20.0,vertical: 20.0),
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
                Center(
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundImage: AssetImage('assets/3.png'), // Replace with your avatar asset path
                        radius:40,
                        backgroundColor: Colors.transparent,
                      ),
                      SizedBox(width:20),
                      Text(
                        'Medicine \nInteraction\nChecker',
                        style: TextStyle(
                          fontSize: 30.0,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF055D23),
                          fontFamily: 'Fredoka',
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20.0),
                TextField(
                  controller: medicine1Controller,
                  decoration: InputDecoration(
                    labelText: 'Enter Medicine Name',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    filled: true,
                    fillColor: Color(0xFCE6FFE9),
                    contentPadding: EdgeInsets.symmetric(vertical: 15.0, horizontal: 20.0),
                  ),
                  style: TextStyle(
                    fontSize: 20.0,
                    fontFamily: 'BalooBhaijaan2',
                    color: Color(0xF2000000),
                  ),
                ),
                SizedBox(height: 20.0),
                TextField(
                  controller: medicine2Controller,
                  decoration: InputDecoration(
                    labelText: 'Enter Medicine Name',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    filled: true,
                    fillColor: Color(0xFCE6FFE9),
                    contentPadding: EdgeInsets.symmetric(vertical: 15.0, horizontal: 20.0),
                  ),
                  style: TextStyle(
                    fontSize: 20.0,
                    fontFamily: 'BalooBhaijaan2',
                    color: Color(0xF2000000),
                  ),
                ),
                SizedBox(height: 25.0),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: checkInteraction,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF06752B),
                        padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 50.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                      ),
                      child: Text(
                        'Check Interaction',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'BalooBhaijaan2',
                          color: Color(0xFFFFFFFF),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: resetFields,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFB00020),
                        padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 50.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15.0),
                        ),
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
                if (interactionResult.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Interaction Result:',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'BalooBhaijaan2',
                          color: Color(0xFF0F7008),
                        ),
                      ),
                      SizedBox(height: 10.0),
                      Card(
                        color: Colors.teal[50],
                        elevation: 3,
                        margin: EdgeInsets.symmetric(vertical: 5.0),
                        child: ListTile(
                          title: Text(
                            interactionResult,
                            style: TextStyle(
                              fontSize: 20,
                              fontFamily: 'BalooBhaijaan2',
                              color: Color(0xF2000000),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          leading: Icon(
                            Icons.warning,
                            color: Color(0xFF0F7008),
                          ),
                        ),
                      ),
                      SizedBox(height: 10.0),
                      Text(
                        'Explanation:',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'BalooBhaijaan2',
                          color: Color(0xFF0F7008),
                        ),
                      ),
                      SizedBox(height: 10.0),
                      if (explanationResult.isNotEmpty)
                        Card(
                          color: Colors.teal[50],
                          elevation: 3,
                          margin: EdgeInsets.symmetric(vertical: 5.0),
                          child: ListTile(
                            leading: Icon(
                              Icons.info,
                              color: Color(0xFF0F7008),
                            ),
                            title: Text(
                              explanationResult,
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'BalooBhaijaan2',
                                color: Color(0xFF4D4D4D),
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
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: MedicineInteractionChecker(),
  ));
}
