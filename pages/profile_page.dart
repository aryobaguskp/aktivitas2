import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: AppBar(
        title: const Text("Profile"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            // FOTO PROFILE
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blue,

              child: Icon(
                Icons.person,
                size: 50,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 20),

            // NAMA
            const Text(
              "Aryo Bagus",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              "Mahasiswa PAB",
              style: TextStyle(
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 30),

            // DATA PROFILE
            profileItem(
              Icons.phone,
              "146210012345",
            ),

            profileItem(
              Icons.email,
              "pab2023@gmail.com",
            ),

            profileItem(
              Icons.location_on,
              "Surabaya",
            ),

            profileItem(
              Icons.school,
              "Teknik Informatika",
            ),
          ],
        ),
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        selectedItemColor: Colors.blue,

        onTap: (index) {

          if (index == 0) {
            Navigator.pop(context);
          }

          if (index == 1) {
            Navigator.pop(context);
          }
        },

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.medical_services),
            label: "Dokter",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }

  Widget profileItem(IconData icon, String text) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),

      child: ListTile(
        leading: Icon(
          icon,
          color: Colors.blue,
        ),

        title: Text(text),
      ),
    );
  }
}