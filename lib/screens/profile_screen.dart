import 'package:flutter/material.dart';
import '../widgets/profile_field.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isWeb = MediaQuery.of(context).size.width > 600;
    final contentWidth = isWeb ? 420.0 : double.infinity;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Center(
          child: Container(
            width: contentWidth,
            padding: const EdgeInsets.all(20),
            child: ListView(
              children: [
                // ---------- HEADER ----------
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          backgroundColor: Colors.deepPurple,
                          radius: 22,
                          child: Text(
                            "A",
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              "Welcome back,",
                              style: TextStyle(color: Colors.grey),
                            ),
                            Text(
                              "Anna Paul",
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Icon(Icons.notifications_none, size: 30),
                  ],
                ),

                const SizedBox(height: 30),

                // ---------- USER PROFILE TITLE ----------
                const Center(
                  child: Text(
                    "User Profile",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                  ),
                ),

                const SizedBox(height: 25),

                // ---------- MIDDLE CIRCLE AVATAR ----------
                const CircleAvatar(
                  radius: 45,
                  backgroundColor: Colors.deepPurple,
                  child: Text(
                    "AP",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // ---------- NAME BOX ----------
                const ProfileField(title: "Name", value: "Anna Paul"),

                // ---------- STUDENT ID BOX ----------
                const ProfileField(title: "Student ID", value: "2110392"),

                // ---------- EMAIL BOX ----------
                const ProfileField(title: "Email", value: "2110392@iub.edu.bd"),

                const SizedBox(height: 20),

                // ---------- BIO BOX ----------
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 5,
                        offset: Offset(1, 3),
                      ),
                    ],
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Bio / Story",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "\"I’m a computer science student building my skills in programming, data analysis, and hands-on tech projects. I enjoy learning new technologies and aim to grow in data analytics and software development!\"",
                        style: TextStyle(fontSize: 14, height: 1.4),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
