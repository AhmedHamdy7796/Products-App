import 'package:flutter/material.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 40),
            Center(
              child: CircleAvatar(
                radius: 90,
                child: Image.asset(
                  'assets/images/Ellipse 3.png',
                ),
              ),
            ),
            // SizedBox(),
            const Text(
              "Edit Profile",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            // First Name
            const Text("First Name"),
            const SizedBox(height: 5),
            TextField(
              decoration: InputDecoration(
                hintText: "Sabrina",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 15),
            // Last Name
            const Text("Last Name"),
            const SizedBox(height: 5),
            TextField(
              decoration: InputDecoration(
                hintText: "Aryan",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            // Username
            const Text("Username"),
            const SizedBox(height: 5),
            TextField(
              decoration: InputDecoration(
                hintText: "@Sabrina",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            // Email
            const Text("Email"),
            const SizedBox(height: 5),
            TextField(
              decoration: InputDecoration(
                hintText: "@SabrinaAry20B@gmailcom",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            // Phone Number
            const Text("Phone Number"),
            const SizedBox(height: 5),
            TextField(
              decoration: InputDecoration(
                hintText: "+234 904 6470",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            // Birth
            const Text("Birth"),
            const SizedBox(height: 5),
            DropdownButtonFormField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: "2000",
                  child: Text("2000"),
                ),
                DropdownMenuItem(
                  value: "2001",
                  child: Text("2001"),
                ),
                DropdownMenuItem(
                  value: "2002",
                  child: Text("2002"),
                ),
              ],
              onChanged: (value) {},
            ),

            const SizedBox(height: 15),

            // Gender
            const Text("Gender"),
            const SizedBox(height: 5),
            DropdownButtonFormField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: "Male",
                  child: Text("Male"),
                ),
                DropdownMenuItem(
                  value: "Female",
                  child: Text("Female"),
                ),
              ],
              onChanged: (value) {},
            ),

            const SizedBox(height: 25),

            // Change Password Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                  ),
                ),
                child: const Text("Change Password"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
