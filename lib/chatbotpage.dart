import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ChatScreen extends StatefulWidget {
  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  List<Map<String, String>> _messages = [];
  List<String> _symptoms = []; // List to store symptoms

  @override
  void initState() {
    super.initState();
    _messages.add({
      'type': 'bot',
      'message': 'Welcome to MediBot! Please enter your symptoms one by one. When you\'re ready, type "predict" to get a disease prediction.'
    });
  }
  void _sendMessage() async {
    if (_controller.text.trim().isEmpty) return;

    final userMessage = _controller.text.trim();

    // Add user message to the chat
    setState(() {
      _messages.add({'type': 'user', 'message': userMessage});
    });

    _controller.clear();

    if (userMessage.toLowerCase() == 'predict') {
      // Check if there are symptoms to predict the disease
      if (_symptoms.isNotEmpty) {
        final symptoms = _symptoms.join(', ');

        // Call the prediction API
        try {
          final response = await http.post(
            Uri.parse('http://192.168.85.125:5000/api/predict_disease'),
            headers: {'Content-Type': 'application/json'},
            body: json.encode({'symptoms': symptoms}),
          );

          if (response.statusCode == 200) {
            final data = json.decode(response.body);
            final results = data['results'] as List<dynamic>;

            setState(() {
              _messages.add({
                'type': 'bot',
                'message': 'Predicted Diseases and Precautions:'
              });

              for (var result in results) {
                final disease = result['disease'];
                final precaution = result['precaution'];
                _messages.add({
                  'type': 'bot',
                  'message': 'Disease: $disease\nPrecaution: $precaution'
                });
              }

              _messages.add({
                'type': 'bot',
                'message': 'Would you like to continue or exit? Type "continue" to reset or "no" to go back.'
              });
            });
          } else {
            setState(() {
              _messages.add({'type': 'bot', 'message': 'Error: Unable to predict disease.'});
            });
          }
        } catch (e) {
          setState(() {
            _messages.add({'type': 'bot', 'message': 'Error: $e'});
          });
        }
      } else {
        setState(() {
          _messages.add({'type': 'bot', 'message': 'Please enter at least one symptom before prediction.'});
        });
      }
    } else if (userMessage.toLowerCase() == 'continue') {
      _resetChat(); // Reset the chat if the user wants to continue
    } else if (userMessage.toLowerCase() == 'no') {
      _navigateToDashboard(); // Navigate back to the previous page
    } else {
      // Add the symptom to the list without repeating the message
      if (!_symptoms.contains(userMessage)) {
        setState(() {
          _symptoms.add(userMessage); // Store symptom
          _messages.add({'type': 'bot', 'message': 'Symptom added. You can add more symptoms or type "predict" to proceed.'});
        });
      } else {
        setState(() {
          _messages.add({'type': 'bot', 'message': 'This symptom is already added. Please add a different symptom.'});
        });
      }
    }
  }

  void _navigateToDashboard() {
    Navigator.of(context).pop();
  }

  void _resetChat() {
    setState(() {
      _messages.clear();
      _symptoms.clear(); // Clear symptoms for a new session
      _messages.add({
        'type': 'bot',
        'message': 'Welcome back! Please enter your symptoms one by one. When you\'re ready, type "predict" to get a disease prediction.'
      });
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
      body: Center(
        child: Container(
          padding: EdgeInsets.all(5.0),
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
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    backgroundImage: AssetImage('assets/1.png'),
                    radius: 40,
                    backgroundColor: Colors.transparent,
                  ),
                  SizedBox(width: 10),
                  Text(
                    'Medibot',
                    style: TextStyle(
                      fontSize: 30.0,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF055D23),
                      fontFamily: 'Fredoka',
                    ),
                  ),
                ],
              ),
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.all(8.0),
                  itemCount: _messages.length,
                  itemBuilder: (context, index) {
                    final message = _messages[index];
                    final isUser = message['type'] == 'user';

                    return Row(
                      mainAxisAlignment:
                      isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
                      children: [
                        if (!isUser)
                          CircleAvatar(
                            radius: 20.0,
                            backgroundImage: AssetImage('assets/1.png'),
                            backgroundColor: Colors.transparent,
                          ),
                        if (!isUser) SizedBox(width: 10.0),
                        Container(
                          margin: EdgeInsets.symmetric(vertical: 5.0),
                          padding: EdgeInsets.all(12.0),
                          constraints: BoxConstraints(maxWidth: 250.0),
                          decoration: BoxDecoration(
                            color: isUser ? Color(0xFCE6FFE9) : Color(0xE6EEFFFC),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20),
                              bottomLeft: isUser ? Radius.circular(20) : Radius.zero,
                              bottomRight: isUser ? Radius.zero : Radius.circular(20),
                            ),
                            border: Border.all(
                              color: isUser ? Color(0xFF06752B) : Colors.grey,
                              width: 0.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                offset: Offset(0, 2),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                          child: Text(
                            message['message'] ?? '',
                            style: TextStyle(
                              fontSize: 16.0,
                              fontFamily: 'BalooBhaijaan2',
                              color: Color(0xF2000000),
                            ),
                          ),
                        ),
                        if (isUser) SizedBox(width: 10.0),
                        if (isUser)
                          CircleAvatar(
                            radius: 20.0,
                            backgroundImage: AssetImage('assets/user.png'),
                            backgroundColor: Colors.transparent,
                          ),
                      ],
                    );
                  },
                ),
              ),
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        decoration: InputDecoration(
                          hintText: 'Enter a message...',
                          hintStyle: TextStyle(
                            color: Colors.grey,
                            fontSize: 16.0,
                            fontFamily: 'BalooBhaijaan2',
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30.0),
                          ),
                          filled: true,
                          fillColor: Color((0xFCE6FFE9)),
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 20.0, vertical: 10.0),
                        ),
                        onSubmitted: (value) => _sendMessage(),
                      ),
                    ),
                    SizedBox(width: 8.0),
                    IconButton(
                      icon: Icon(Icons.send, color: Color(0xFF06752B)),
                      onPressed: _sendMessage,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
