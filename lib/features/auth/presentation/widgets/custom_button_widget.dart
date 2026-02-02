import 'package:flutter/material.dart';

class CustomButtonWidget extends StatelessWidget {
  final GlobalKey<FormState>? formKey;
  final VoidCallback? onTap;
  final String text;

  const CustomButtonWidget({
    super.key,
    this.formKey,
    this.onTap,
    this.text = 'Login',
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: () {
          if (formKey?.currentState?.validate() ?? false) {
            onTap?.call();
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF5A009D),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          shadowColor: Colors.transparent,
          elevation: 0,
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: Color(0xffFFFFFF),
          ),
        ),
      ),
    );
  }
}
