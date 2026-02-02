import 'package:flutter/material.dart';
import 'package:products/features/profile/presentation/widgets/custom_list_tile.dart';

class ProfileBodySection extends StatelessWidget {
  const ProfileBodySection({super.key});

  static List<Map<String, dynamic>> items = [
    {'title': 'Favorites', 'icon': Icons.favorite},
    {'title': 'Downloads', 'icon': Icons.download},
    {'title': 'Languages', 'icon': Icons.language},
    {'title': 'Location', 'icon': Icons.location_city},
    {'title': 'Subscribtion', 'icon': Icons.subscript},
    {'title': 'Display', 'icon': Icons.display_settings},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 10,
      ),
      child: ListView.builder(
        itemCount: items.length,
        itemBuilder: (BuildContext context, int index) {
          return Column(
            children: [
              
              CustomListTile(
                title: items[index]['title'],
                icon: items[index]['icon'],
              ),
              index == 1 || index == 5
                  ? Divider()
                  : SizedBox(),
            ],
          );
        },
      ),
    );
  }
}
