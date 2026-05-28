import 'package:flutter/material.dart';
import '../models/doctor.dart';
import 'profile_page.dart';

class ConfirmationPage extends StatelessWidget {
  final Doctor doctor;

  ConfirmationPage({required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Konfirmasi"),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Card(
            elevation: 5,
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.calendar_today,
                    size: 60,
                    color: Colors.blue,
                  ),

                  SizedBox(height: 20),

                  Text(
                    "Apakah anda yakin ingin membuat janji temu dengan ${doctor.name}?",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18),
                  ),

                  SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey,
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text("Tidak"),
                      ),

                      ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Janji temu berhasil dibuat"),
                            ),
                          );
                        },
                        child: Text("Ya"),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}