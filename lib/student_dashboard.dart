import 'package:flutter/material.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              print("Logout clicked");
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Header
            Row(
              children: [
                const CircleAvatar(
                  radius: 35,
                  backgroundImage: AssetImage("assets/images/student.jpg"),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Christian Kerby Navallo",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text("ID: 123-456"),
                    Text("BSIT 3RD YEAR"),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Student Information Card
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: const [
                  ListTile(
                    leading: Icon(Icons.email),
                    title: Text("c.navallo.545783@umindanao.edu.ph"),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.phone),
                    title: Text("+63 951 263 6112"),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.home),
                    title: Text("Boulevard, Davao City, Philippines"),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Subjects List
            const Text(
              "Subjects",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // Subject 1
            Card(
              child: ListTile(
                title: const Text("Mobile App Development"),
                subtitle: const Text(
                  "Instructor: Mr. Velez\nSchedule: Mon/Fri 1:30 - 3:30 PM",
                ),
              ),
            ),
            // Subject 2
            Card(
              child: ListTile(
                title: const Text("Professional Track for IT"),
                subtitle: const Text(
                  "Instructor: Mrs. Barbosa\nSchedule: Mon/Fri 3:30 - 5:30 PM",
                ),
              ),
            ),
            // Subject 3
            Card(
              child: ListTile(
                title: const Text("Systems Architecture"),
                subtitle: const Text(
                  "Instructor: Dr. Latina\nSchedule: Fri 5:30 - 7:30 PM",
                ),
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print("Add Subject Clicked!");
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
