import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../di/di.dart';
import '../../models/image_format.dart';
import '../../routes.dart';
import '../../theme/theme_toggle_action.dart';
import '../../widgets/app_navigation_bar.dart';
import 'bloc/formats_bloc.dart';

class ImageFormatsPage extends StatelessWidget {
  const ImageFormatsPage({super.key});

  // Переход на экран детализации
  void openDetails(BuildContext context, ImageFormat format) {
    Navigator.pushNamed(context, Routes.detail, arguments: format);
  }

  // Карточка формата
  Widget formatCard(BuildContext context, ImageFormat format) {
    return Card(
      child: ListTile(
        leading: Icon(format.icon),
        title: Text(
          format.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          format.description,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () => openDetails(context, format),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double platformPadding = (kIsWeb ||
            defaultTargetPlatform == TargetPlatform.windows ||
            defaultTargetPlatform == TargetPlatform.macOS ||
            defaultTargetPlatform == TargetPlatform.linux) //десктоп, веб
        ? 50
        : 20;

    final width = MediaQuery.sizeOf(context).width;
    final borderColor = Theme.of(context).colorScheme.outline;

    return BlocProvider(
      create: (_) => getIt<FormatsBloc>()..add(const LoadFormatsEvent()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Практическая 9',
            style: TextStyle(fontFamily: 'Lobster', fontSize: 26),
          ),
          actions: const [
            ThemeToggleAction(),
          ],
        ),
        body: BlocBuilder<FormatsBloc, FormatsState>(
          builder: (context, state) {
            switch (state) {
              case FormatsInitial():
                return const Center(child: Text('Данные еще не загружены'));

              case FormatsLoading():
                return const Center(child: CircularProgressIndicator());

              case FormatsError(:final message):
                return Center(child: Text(message));

              case FormatsLoaded(:final formats):
                if (formats.isEmpty) {
                  return const Center(child: Text('Список пуст'));
                }
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Название ПО
                      Container(
                        padding: const EdgeInsets.all(16),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          border: Border.all(color: borderColor),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'Форматы изображений',
                          style: TextStyle(fontFamily: 'Lobster', fontSize: 30),
                        ),
                      ),
                      SizedBox(height: platformPadding),

                      // Описание ПО
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          border: Border.all(color: borderColor),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'Формат изображения - это способ хранения графической '
                          'информации в файле. Форматы делятся на растровые '
                          '(изображение состоит из пикселей) и векторные '
                          '(изображение описывается геометрическими фигурами). '
                          'Они различаются типом сжатия (с потерями или без), '
                          'поддержкой прозрачности, анимации и областью '
                          'применения.',
                        ),
                      ),
                      SizedBox(height: platformPadding),

                      // Горизонтальный ListView
                      SizedBox(
                        height: 140,
                        child: ListView.separated(
                          padding: EdgeInsets.zero,
                          scrollDirection: Axis.horizontal,
                          itemCount: formats.length,
                          separatorBuilder: (context, index) =>
                              const SizedBox(width: 12),
                          itemBuilder: (context, index) {
                            final format = formats[index];
                            return ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: SizedBox(
                                width: 210,
                                // SVG не поддерживается Image.asset, поэтому рисуем через flutter_svg
                                child: format.asset.endsWith('.svg')
                                    ? SvgPicture.asset(
                                        format.asset,
                                        fit: BoxFit.cover,
                                      )
                                    : Image.asset(
                                        format.asset,
                                        fit: BoxFit.cover,
                                      ),
                              ),
                            );
                          },
                        ),
                      ),
                      SizedBox(height: platformPadding),

                      if (width > 600)
                        GridView.builder(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: formats.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            mainAxisExtent: 96,
                          ),
                          itemBuilder: (context, index) =>
                              formatCard(context, formats[index]),
                        )
                      else
                        ListView.separated(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: formats.length,
                          separatorBuilder: (context, index) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) =>
                              formatCard(context, formats[index]),
                        ),
                      SizedBox(height: platformPadding),
                      const Divider(color: Colors.grey, thickness: 1, height: 1),
                      SizedBox(height: platformPadding),

                      // чисто я)
                      Row(
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              border: Border.all(color: borderColor),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.person_outline, size: 36),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Container(
                              height: 56,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                border: Border.all(color: borderColor),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text(
                                'Дубенсков Михаил Петрович ИКБО-61-23',
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
            }
          },
        ),
        bottomNavigationBar: const AppNavigationBar(selectedIndex: 0),
      ),
    );
  }
}
