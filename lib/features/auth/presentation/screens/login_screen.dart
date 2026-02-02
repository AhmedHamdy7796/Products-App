import 'package:flutter/material.dart';
import 'package:products/features/auth/presentation/widgets/custom_button_widget.dart';
import 'package:products/core/widgets/custom_text_field.dart';
import 'package:products/features/auth/presentation/widgets/remember_me_widget.dart';
import 'package:products/features/auth/presentation/widgets/social_login_section.dart';
import 'package:products/features/auth/presentation/widgets/welcome_back_widget.dart';
import 'package:products/features/main/presentation/screens/main_screen.dart';
import 'package:products/core/helper/validators.dart';
import 'package:dio/dio.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Dio dio = Dio();
  Future<void> loginUser() async {
    try {
      var response = await dio.post(
        'https://accessories-eshop.runasp.net/api/auth/login',
        data: {
          'username': emailController.text,
          'password': passwordController.text,
        },
      );
      debugPrint('Login Successful: ${response.data}');
    } on DioException catch (e) {
      String errorMessage =
          e.response?.data.toString() ?? 'e.message.toString()';
      debugPrint('Login Failed: $errorMessage');
    } catch (e) {
      debugPrint('An unexpected error occurred: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 100),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                WelcomBackWidget(),
                SizedBox(height: 52),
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
                RememberMeWidget(),
                SizedBox(height: 60),
                CustomButtonWidget(
                  formKey: _formKey,
                  onTap: () {
                    debugPrint('email : ${emailController.text}');
                    debugPrint('password : ${passwordController.text}');
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (context) => MainScreen()),
                    );
                  },
                ),
                SizedBox(height: 30),
                SocialLoginSection(text: 'SignUp'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
