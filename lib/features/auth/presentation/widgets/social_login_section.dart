import 'package:flutter/material.dart';
import 'package:products/features/auth/presentation/screens/sign_up_screen.dart';

class SocialLoginSection extends StatelessWidget {
  const SocialLoginSection({super.key, required this.text});
final String text;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 30),

        // --------- OR WITH ---------
        Row(
          children: [
            Expanded(child: Divider(color: Colors.grey)),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: Text("Or With"),
            ),
            Expanded(child: Divider(color: Colors.grey)),
          ],
        ),

        const SizedBox(height: 20),

        // --------- SOCIAL BUTTONS ---------
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _simpleButton("GitHub"),
            const SizedBox(width: 20),
            _simpleButton("GitLab"),
          ],
        ),

        const SizedBox(height: 30),

        // --------- SIGN UP TEXT ---------
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Don't have an account ? "),
            GestureDetector(
              onTap: () {},
              child: InkWell(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => SignUpScreen(),
                    ),
                  );
                },
                child: const Text(
                  "Sign Up",
                  style: TextStyle(
                    color: Colors.purple,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        )
      ],
    );
  }

  // ------- زر بسيط بعرض أكبر -------
  Widget _simpleButton(String text) {
    return Container(
      width: 140,
      height: 45,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(fontSize: 16),
      ),
    );
  }
}

// class CustomButtonIcon extends StatelessWidget {
//   const CustomButtonIcon({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return ButtonIcon();
//   }
// }
