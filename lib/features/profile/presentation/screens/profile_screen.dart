import 'package:flutter/material.dart';
import 'package:products/core/themeing/swith_theme_list_tile.dart';
import 'package:products/features/profile/presentation/widgets/custom_app_bar_widget.dart';
import 'package:products/features/profile/presentation/widgets/user_info_section.dart';
import 'package:products/features/profile/presentation/screens/profile_body_section.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: CustomAppBar(),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              UserInfoSection(),
              SizedBox(height: 30),
              SwitchThemeListTile(),
              SizedBox(
                height: 400,
                child: ProfileBodySection(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
