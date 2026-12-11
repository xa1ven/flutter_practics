import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../models/image_format.dart';
import '../theme/theme_toggle_action.dart';
import '../widgets/app_navigation_bar.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final format = ModalRoute.of(context)!.settings.arguments as ImageFormat;

    return Scaffold(
      appBar: AppBar(
        title: Text(format.name.toUpperCase()),
        actions: const [
          ThemeToggleAction(),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Картинка
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: SizedBox(
                  width: 240,
                  height: 160,
                  child: format.asset.endsWith('.svg')
                      ? SvgPicture.asset(format.asset, fit: BoxFit.cover)
                      : Image.asset(format.asset, fit: BoxFit.cover),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Описание пункта
            Text(format.details, style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
      bottomNavigationBar: const AppNavigationBar(selectedIndex: 0),
    );
  }
}
