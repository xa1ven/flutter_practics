import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';

part 'format_database.g.dart';

/// Таблица форматов изображений
@DataClassName('ImageFormatRow')
class ImageFormats extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get description => text()();
  TextColumn get details => text()();
  TextColumn get iconName => text()();
  TextColumn get asset => text()();
}

/// Локальная бд
@lazySingleton
@DriftDatabase(tables: [ImageFormats])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  /// Конструктор для тестов
  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 1;

  /// Миграция и начальное заполнение таблицы
  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();

          await batch((batch) {
            batch.insertAll(imageFormats, [
              ImageFormatsCompanion.insert(
                name: 'JPEG',
                description:
                    'Растровый, сжатие с потерями, подходит для фотографий',
                details:
                    'JPEG - самый распространенный формат для фотографий. '
                    'Использует сжатие с потерями: степень сжатия можно '
                    'настраивать, жертвуя качеством ради размера файла. Не '
                    'поддерживает прозрачность и плохо подходит для текста и '
                    'четких линий.',
                iconName: 'photo_camera',
                asset: 'assets/images/format_jpeg.jpeg',
              ),
              ImageFormatsCompanion.insert(
                name: 'PNG',
                description:
                    'Растровый, сжатие без потерь, поддерживает прозрачность',
                details:
                    'PNG - растровый формат со сжатием без потерь. '
                    'Поддерживает полупрозрачность (альфа-канал), поэтому '
                    'часто используется для иконок, логотипов, скриншотов и '
                    'элементов интерфейса.',
                iconName: 'layers',
                asset: 'assets/images/format_png.png',
              ),
              ImageFormatsCompanion.insert(
                name: 'GIF',
                description: 'Палитра до 256 цветов, поддерживает анимацию',
                details:
                    'GIF - один из старейших форматов в интернете. Палитра '
                    'ограничена 256 цветами, зато формат поддерживает простую '
                    'анимацию и прозрачность. Сегодня используется в основном '
                    'для коротких анимаций.',
                iconName: 'gif_box',
                asset: 'assets/images/format_gif.gif',
              ),
              ImageFormatsCompanion.insert(
                name: 'WebP',
                description:
                    'Формат от Google: сжатие с потерями и без, анимация',
                details:
                    'WebP - современный формат, разработанный Google. '
                    'Поддерживает сжатие с потерями и без потерь, прозрачность '
                    'и анимацию. При том же качестве файлы WebP обычно меньше '
                    'JPEG и PNG, поэтому формат популярен на сайтах.',
                iconName: 'language',
                asset: 'assets/images/format_webp.webp',
              ),
              ImageFormatsCompanion.insert(
                name: 'SVG',
                description:
                    'Векторный формат на основе XML, масштабируется без потерь',
                details:
                    'SVG - векторный формат на основе XML. Изображение '
                    'описывается фигурами, линиями и кривыми, поэтому '
                    'масштабируется без потери качества. Подходит для иконок, '
                    'логотипов и иллюстраций, но не для фотографий.',
                iconName: 'polyline',
                asset: 'assets/images/format_svg.svg',
              ),
              ImageFormatsCompanion.insert(
                name: 'BMP',
                description:
                    'Растровый формат без сжатия, файлы большого размера',
                details:
                    'BMP - растровый формат, разработанный Microsoft. Обычно '
                    'хранит изображение без сжатия, поэтому файлы получаются '
                    'очень большими. В вебе почти не используется, но '
                    'открывается практически любыми программами.',
                iconName: 'grid_on',
                asset: 'assets/images/format_bmp.bmp',
              ),
            ]);
          });
        },
      );
}

/// Соединение с локальной бд
QueryExecutor _openConnection() {
  return driftDatabase(
    name: 'formats_drift',
    native: const DriftNativeOptions(
      databaseDirectory: getApplicationSupportDirectory,
    ),
  );
}
