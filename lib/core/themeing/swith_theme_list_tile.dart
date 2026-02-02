import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:products/features/home/presentation/cubits/themes_cubit/app_theme_cubit.dart';


class SwitchThemeListTile extends StatefulWidget {
  const SwitchThemeListTile({super.key});

  @override
  State<SwitchThemeListTile> createState() =>
      _SwitchThemeListTileState();
}

class _SwitchThemeListTileState
    extends State<SwitchThemeListTile> {
  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        bool isDark = themeMode == ThemeMode.dark;
        return SwitchListTile(
          title: Text(
            'Dark Theme',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w500,
            ),
          ),
          value: isDark,
          onChanged: (value) {
            context.read<ThemeCubit>().swithTheme();
            log("new value: $value");
          },
        );
      },
    );
  }
}
