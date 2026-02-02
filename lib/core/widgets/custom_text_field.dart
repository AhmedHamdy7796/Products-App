import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    required this.label,
    required this.hint,
    this.obscureText,
    this.icon,
    this.validator,
    required this.controller,
  });

  final String label;
  final String hint;
  final bool? obscureText;
  final IconData? icon;
  final TextEditingController controller;
  final String? Function(String?)? validator;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _isObscure;

  @override
  void initState() {
    super.initState();
    _isObscure = widget.obscureText ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).primaryColor,
          ),
        ),
        SizedBox(height: 7),
        TextFormField(
          controller: widget.controller,
          obscureText: _isObscure,
          validator: (value) {
            if (widget.validator != null) {
              return widget.validator!(value);
            }
            if (value == null || value.isEmpty) {
              return 'this field is required';
            }
            return null;
          },
          decoration: InputDecoration(
            hintText: widget.hint,
            suffixIcon: widget.obscureText == true
                ? IconButton(
                    onPressed: () {
                      setState(() {
                        _isObscure = !_isObscure;
                      });
                    },
                    icon: Icon(
                      _isObscure ? Icons.visibility : Icons.visibility_off,
                    ),
                  )
                : (widget.icon != null ? Icon(widget.icon) : null),
          ),
        ),
      ],
    );
  }
}
