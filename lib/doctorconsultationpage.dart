import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:clipboard/clipboard.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:csv/csv.dart';
import 'dart:math';

class DoctorConsultationPage extends StatefulWidget {
  @override
  _DoctorConsultationPageState createState() => _DoctorConsultationPageState();
}

class _DoctorConsultationPageState extends State<DoctorConsultationPage> {
  final bool isSubscriber = true; // Should be determined by your authentication logic
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, String>> doctorData = [];
  List<Map<String, String>> filteredDoctors = [];
  String? selectedDoctorName; // Store the selected doctor's name here

  @override
  void initState() {
    super.initState();
    _loadCSVData();
  }

  Future<void> _loadCSVData() async {
    final rawData = await rootBundle.loadString('assets/doctors.csv');
    List<List<dynamic>> listData = const CsvToListConverter().convert(rawData);
    setState(() {
      doctorData = listData
          .skip(1) // Skip the header row
          .map((row) => {
        'Name': row[0].toString(),
        'URL': row[1].toString(),
        'Specialization': row[2].toString(),
      })
          .toList();
      filteredDoctors = List.from(doctorData);
    });
  }

  void _performSearch(String query) {
    setState(() {
      filteredDoctors = doctorData
          .where((doctor) => doctor['Specialization']!
          .toLowerCase()
          .contains(query.toLowerCase()))
          .toList();
    });
  }

  void _getDiscountCode(String doctorName) {
    // Generate a random number for the discount code
    String trimmedDoctorName = doctorName.startsWith('Dr. ')
        ? doctorName.substring(3)
        : doctorName;

    final random = Random();
    final int randomNumber = random.nextInt(10000);

    final String discountCode =
        '$trimmedDoctorName-$randomNumber'; // Generate discount code

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Discount Code'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton(
                onPressed: () {
                  FlutterClipboard.copy(discountCode).then((value) {
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content:
                          Text('Discount code copied to clipboard!')),
                    );
                  });
                },
                child: Text(discountCode),
              ),
              SizedBox(height: 10),
              Text(
                  'Use this code while making payment to get a discount on your consultation with $doctorName'),
            ],
          ),
        );
      },
    );
  }

  void _visitWebsite(String url) async {
    launchUrl(
      Uri.parse(Uri.decodeFull(url.trim())),
      mode: LaunchMode.externalApplication,
    );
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
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Container(
                padding: EdgeInsets.all(20.0),
                margin: EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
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
                          backgroundImage: AssetImage('assets/2.png'),
                          radius: 40,
                          backgroundColor: Colors.transparent,
                        ),
                        SizedBox(width: 5),
                        Text(
                          'Doctor \nConsultation',
                          style: TextStyle(
                            fontSize: 30.0,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF055D23),
                            fontFamily: 'Fredoka',
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height:5),
                    Container(
                      width: 350, // Adjust the width as needed
                      height: 50, // Adjust the height as needed
                      decoration: BoxDecoration(
                        color: Color(0xFCE6FFE9),
                        borderRadius: BorderRadius.circular(15.0), // Adjust the radius as needed
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.2),
                            blurRadius: 10,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          labelText: 'Search...',
                          labelStyle: TextStyle(
                            fontSize: 14.0, // Reduced font size
                            fontFamily: 'BalooBhaijaan2',
                            color: Colors.black,
                          ),
                          hintText: 'e.g. Homeopathy, General...',
                          prefixIcon: Icon(Icons.search, size: 20), // Reduced icon size
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0),
                            borderSide: BorderSide(color: Colors.black),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0),
                            borderSide: BorderSide(color: Colors.black),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0),
                            borderSide: BorderSide(color: Colors.black),
                          ),
                          filled: true,
                          fillColor: Color(0xFCE6FFE9),
                          contentPadding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0), // Adjust padding for a smaller input
                        ),
                        style: TextStyle(
                          fontSize: 14.0, // Reduced font size
                          fontFamily: 'BalooBhaijaan2',
                          color: Color(0xF2000000),
                        ),
                        onChanged: _performSearch,
                      ),
                    ),

                    SizedBox(height: 20),
                    Expanded(
                      child: filteredDoctors.isNotEmpty
                          ? ListView.builder(
                        itemCount: filteredDoctors.length,
                        itemBuilder: (context, index) {
                          final doctor = filteredDoctors[index];
                          return Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15.0),
                              side: BorderSide(
                                  color: Colors.black, width: 1.0),
                            ),
                            color: Color(0xFCE6FFE9),
                            margin:
                            EdgeInsets.symmetric(vertical: 10.0),
                            elevation: 4,
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    doctor['Name']!,
                                    style: TextStyle(
                                      fontSize: 20.0,
                                      fontFamily: 'BalooBhaijaan2',
                                      fontWeight: FontWeight.w900,
                                      color: Color(0xFF000000),
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  Text(
                                    doctor['Specialization']!,
                                    style: TextStyle(
                                      fontSize: 16.0,
                                      fontFamily: 'BalooBhaijaan2',
                                      color: Color(0xFF000000),
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      ElevatedButton.icon(
                                        onPressed: () {
                                          setState(() {
                                            selectedDoctorName =
                                            doctor['Name'];
                                          });
                                          _visitWebsite(
                                              doctor['URL']!);
                                        },
                                        icon: Icon(Icons.link,
                                            color: Colors.black),
                                        label: Text(
                                          'Visit Website',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight:
                                            FontWeight.w500,
                                            fontFamily:
                                            'BalooBhaijaan2',
                                            color: Color(0xFF000000),
                                          ),
                                        ),
                                        style:
                                        ElevatedButton.styleFrom(
                                          foregroundColor:
                                          Colors.black,
                                          backgroundColor:
                                          Colors.white,
                                          shape:
                                          RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius
                                                .circular(20),
                                            side: BorderSide(
                                                color: Colors.black,
                                                width: 1.0),
                                          ),
                                          padding:
                                          EdgeInsets.symmetric(
                                              vertical: 10.0,
                                              horizontal: 15.0),
                                        ),
                                      ),
                                      if (isSubscriber)
                                        ElevatedButton.icon(
                                          onPressed: () {
                                            _getDiscountCode(
                                                doctor['Name']!);
                                          },
                                          icon: Icon(
                                              Icons.local_offer,
                                              color: Color(
                                                  0xC5FFFBFB)),
                                          label: Text(
                                            'Get Discount',
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight:
                                              FontWeight.w600,
                                              fontFamily:
                                              'BalooBhaijaan2',
                                              color: Color(
                                                  0xC5FFFBFB),
                                            ),
                                          ),
                                          style:
                                          ElevatedButton.styleFrom(
                                            backgroundColor:
                                            Colors.green,
                                            shape:
                                            RoundedRectangleBorder(
                                              borderRadius:
                                              BorderRadius
                                                  .circular(20),
                                              side: BorderSide(
                                                  color: Color(
                                                      0xFF000000),
                                                  width: 1.0),
                                            ),
                                            padding: EdgeInsets
                                                .symmetric(
                                                vertical: 10.0,
                                                horizontal:
                                                15.0),
                                          ),
                                        ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      )
                          : Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.search_off,
                                size: 50, color: Colors.grey),
                            SizedBox(height: 10),
                            Text(
                              'No results found',
                              style: TextStyle(
                                  fontSize: 18, color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Disclaimer Section
          // Container(
          //   padding: EdgeInsets.all(10.0),
          //   color: Color(0x44064607),
          //   child: Text(
          //     '2024 Pharma Advisor, All Rights Reserved.\nDisclaimer: Result may vary from person to person, please consult your doctor for any health concerns.',
          //       style: TextStyle(
          //       fontSize: 14.0,
          //       color: Colors.black54,
          //       fontFamily: 'BalooBhaijaan2',
          //     ),
          //     textAlign: TextAlign.center,
          //   ),
          // ),
        ],
      ),
    );
  }
}
