import 'package:flutter/material.dart';
import '../models/doctor.dart';
import 'doctor_detail_page.dart';
import 'profile_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<Doctor> doctors = [
    Doctor(
      name: "dr. Ahmad",
      specialty: "Dokter Umum",
      image: "https://i.imgur.com/BoN9kdC.png",
      schedule: "08:00 - 14:00",
      bio: "Dokter umum berpengalaman.",
    ),

    Doctor(
      name: "drg. Sinta",
      specialty: "Dokter Gigi",
      image: "https://i.imgur.com/BoN9kdC.png",
      schedule: "09:00 - 15:00",
      bio: "Spesialis kesehatan gigi.",
    ),

    Doctor(
      name: "drh. Budi",
      specialty: "Dokter Hewan",
      image: "https://i.imgur.com/BoN9kdC.png",
      schedule: "10:00 - 16:00",
      bio: "Dokter hewan profesional.",
    ),

    Doctor(
      name: "dr. Anak",
      specialty: "Dokter Anak",
      image: "https://i.imgur.com/BoN9kdC.png",
      schedule: "08:00 - 13:00",
      bio: "Spesialis anak.",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text("Aplikasi Dokter"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: GridView.builder(
          itemCount: doctors.length,

          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.85,
          ),

          itemBuilder: (context, index) {
            final doctor = doctors[index];

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        DoctorDetailPage(doctor: doctor),
                  ),
                );
              },

              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade300,
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    )
                  ],
                ),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    CircleAvatar(
                      radius: 40,
                      backgroundImage:
                          NetworkImage(doctor.image),
                    ),

                    const SizedBox(height: 15),

                    Text(
                      doctor.specialty,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      doctor.name,
                      style: TextStyle(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
  currentIndex: 0,
  selectedItemColor: Colors.blue,

  onTap: (index) {

    if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const ProfilePage(),
        ),
      );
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
      label: "Profil",
    ),
  ],
),
    );
  }
}