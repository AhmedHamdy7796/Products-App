import 'package:flutter/material.dart';
import 'package:products/features/profile/presentation/screens/edit_profile_screen.dart';

class UserInfoSection extends StatelessWidget {
  const UserInfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 60,
          child: Image.asset('assets/images/profile.jpg'),
        ),
        SizedBox(width: 30),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Sabrina Aryan',
              style: TextStyle(fontSize: 26),
            ),
            Text('SabrinaAry208@gmailcom'),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const EditProfileScreen(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text('Edit Profile'),
            ),
          ],
        ),
      ],
    );
  }
}
