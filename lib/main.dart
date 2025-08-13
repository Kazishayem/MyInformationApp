import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    const textColor = Color.fromARGB(255, 21, 118, 173);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Information",
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Profile Image
            Container(
              width: 150,
              height: 150,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: AssetImage('assets/images/kazishayem.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 15),

            // Title
            const Text(
              "Computer Science & Engineering",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 16, 19, 20),
              ),
            ),
            Divider(color: Colors.blueAccent, thickness: 2),

            // Info rows
            const InfoRow(
              icon: Icons.person,
              label: "Name",
              value: "Kazi Shayem Mahamood",
            ),
            Divider(color: Colors.blueAccent, thickness: 2),
            const InfoRow(
              icon: Icons.email,
              label: "Email",
              value: "kazishayem1234@gmail.com",
            ),
            Divider(color: Colors.blueAccent, thickness: 2),
            const InfoRow(icon: Icons.male, label: "Gender", value: "Male"),
            Divider(color: Colors.blueAccent, thickness: 2),
            const InfoRow(
              icon: Icons.date_range,
              label: "Date of Birth",
              value: "06-02-1999",
            ),
            Divider(color: Colors.blueAccent, thickness: 2),
            const InfoRow(
              icon: Icons.phone,
              label: "Phone Number",
              value: "01881166493",
            ),
            Divider(color: Colors.blueAccent, thickness: 2),

            // New Info
            const InfoRow(
              icon: Icons.home,
              label: "Address",
              value: "Bogarbill,Chattogram",
            ),
            Divider(color: Colors.blueAccent, thickness: 2),
            const InfoRow(
              icon: Icons.school,
              label: "University",
              value: "American International University-Bangladesh (AIUB)",
            ),
            Divider(color: Colors.blueAccent, thickness: 2),
            const InfoRow(
              icon: Icons.menu_book,
              label: "Degree",
              value: "Computer Science & Engineering",
            ),
            Divider(color: Colors.blueAccent, thickness: 2),

            const InfoRow(
              icon: Icons.bloodtype,
              label: "Blood Group",
              value: "o+ (O positive)",
            ),
            Divider(color: Colors.blueAccent, thickness: 2),
          ],
        ),
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const InfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    const textColor = Color.fromARGB(255, 21, 118, 173);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.blueAccent),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              "$label: $value",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
