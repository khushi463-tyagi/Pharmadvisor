import 'package:flutter/material.dart';
import 'dart:async';
import 'package:flutter/services.dart' show rootBundle;
import 'package:csv/csv.dart';

class SideEffectsPredictorPage extends StatefulWidget {
  @override
  _SideEffectsPredictorPageState createState() => _SideEffectsPredictorPageState();
}

class _SideEffectsPredictorPageState extends State<SideEffectsPredictorPage> {
  final TextEditingController _medicineController = TextEditingController();
  Map<String, List<String>> _sideEffectsMap = {};
  List<String> _sideEffects = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadCSV();
  }

  Future<void> _loadCSV() async {
    final rawData = await rootBundle.loadString("assets/medicine_side_effects.csv");
    List<List<dynamic>> listData = const CsvToListConverter().convert(rawData);

    Map<String, List<String>> sideEffectsMap = {};

    // Skip header row and organize data by medicine name
    for (int i = 1; i < listData.length; i++) {
      String medicine = listData[i][0].toString().toLowerCase().trim();
      String sideEffect = listData[i][1].toString().trim();

      if (!sideEffectsMap.containsKey(medicine)) {
        sideEffectsMap[medicine] = [];
      }
      sideEffectsMap[medicine]!.add(sideEffect);
    }

    setState(() {
      _sideEffectsMap = sideEffectsMap;
    });
  }

  void _predictSideEffects() {
    String medicineName = _medicineController.text.toLowerCase().trim();

    setState(() {
      isLoading = true;
    });

    if (_sideEffectsMap.containsKey(medicineName)) {
      // Get the top 5 side effects
      List<String> sideEffects = _sideEffectsMap[medicineName]!.take(5).toList();
      setState(() {
        _sideEffects = sideEffects;
      });
    } else {
      setState(() {
        _sideEffects = ["No side effects found for the entered medicine."];
      });
    }

    setState(() {
      isLoading = false;
    });
  }

  void _reset() {
    setState(() {
      _medicineController.clear();
      _sideEffects.clear();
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
              'assets/logo.png', // Replace with your logo asset path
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
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        padding: EdgeInsets.all(20.0),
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
                                  backgroundImage: AssetImage('assets/5.png'), // Replace with your avatar asset path
                                  radius: 40,
                                  backgroundColor: Colors.transparent,
                                ),
                                SizedBox(width: 20),
                                Text(
                                  'Side Effects \n Predictor',
                                  style: TextStyle(
                                    fontSize: 29.0,
                                    fontWeight: FontWeight.w900,
                                    color: Color(0xFF055D23),
                                    fontFamily: 'Fredoka',
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 20.0),
                            TextField(
                              controller: _medicineController,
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
                            SizedBox(height: 25.0),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ElevatedButton(
                                  onPressed: isLoading ? null : _predictSideEffects,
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
                                    isLoading ? 'Predicting...' : 'Predict Side Effects',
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
                                  onPressed: _reset,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Color(0xFFB00020),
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
                            if (_sideEffects.isNotEmpty)
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Common Side Effects:',
                                    style: TextStyle(
                                      fontSize: 30,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'BalooBhaijaan2',
                                      color: Color(0xFF0F7008),
                                    ),
                                  ),
                                  SizedBox(height: 10.0),
                                  ..._sideEffects.map(
                                        (effect) => Card(
                                      color: Colors.teal[50],
                                      elevation: 3,
                                      margin: EdgeInsets.symmetric(vertical: 5.0),
                                      child: ListTile(
                                        title: Text(
                                          effect,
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
                                  ),
                                  SizedBox(height: 20),
                                  Container(
                                    padding: EdgeInsets.all(10.0),
                                    color: Color(0x44064607),
                                    child: Text(
                                      '       2024 Pharma Advisor, All Rights Reserved.       ',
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
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: SideEffectsPredictorPage(),
  ));
}
