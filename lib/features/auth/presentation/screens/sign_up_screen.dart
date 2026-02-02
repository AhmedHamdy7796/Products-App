import 'package:flutter/material.dart';
import 'package:products/features/main/presentation/screens/main_screen.dart';
import 'package:products/core/helper/validators.dart';
import 'package:products/features/auth/presentation/widgets/custom_button_widget.dart';
import 'package:products/core/widgets/custom_text_field.dart';
import 'package:products/features/auth/presentation/widgets/remember_me_widget.dart';
import 'package:products/features/auth/presentation/widgets/social_login_section.dart';
import 'package:products/features/auth/presentation/widgets/welcome_back_widget.dart';
import 'package:dio/dio.dart';

class SignUpScreen extends StatefulWidget {
  SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController firstnameController = TextEditingController();
  final TextEditingController lastnameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Dio dio = Dio();
  Future<void> SignUpUser() async {
    var response = await dio.post(
      'https://accessories-eshop.runasp.net/api/auth/register',
      data: {
        'username': emailController.text,
        'password': passwordController.text,
      },
    );
    debugPrint('Login Successful: ${response.data}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 100),
        child: SingleChildScrollView(
          child: Column(
            children: [
              WelcomBackWidget(),
              SizedBox(height: 52),

              CustomTextField(
                controller: firstnameController,
                label: 'FirstName',
                hint: 'Please Enter Your FirstName',
                obscureText: false,
              ),
              SizedBox(height: 12),
              CustomTextField(
                controller: lastnameController,
                label: 'lastName',
                hint: 'Please Enter Your LastName',
                obscureText: false,
              ),
              SizedBox(height: 12),
              CustomTextField(
                controller: emailController,
                validator: (validate) =>
                    Validator.validateEmail(validate ?? ''),
                label: 'Email',
                hint: 'sophat.leat@nintrea.live',
                obscureText: false,
              ),
              SizedBox(height: 12),
              CustomTextField(
                controller: passwordController,
                validator: (validate) =>
                    Validator.validatePassword(validate ?? ''),
                label: 'Password',
                hint: 'Please Enter Your Password',
                icon: Icons.visibility,
                obscureText: true,
              ),
              SizedBox(height: 12),
              RememberMeWidget(),
              SizedBox(height: 40),
              CustomButtonWidget(
                text: 'Sign Up',
                formKey: _formKey,
                onTap: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => MainScreen()),
                  );
                },
              ),
              SizedBox(height: 20),
              SocialLoginSection(text: 'Login'),
            ],
          ),
        ),
      ),
    );
  }
}
