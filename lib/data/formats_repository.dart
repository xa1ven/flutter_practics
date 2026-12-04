import 'package:drift/drift.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

import '../models/image_format.dart';
import 'format_database.dart' as db;

@lazySingleton
class FormatsRepository {
  final db.AppDatabase _db;

  FormatsRepository(this._db);

  /// Получить все форматы из локальной бд
  Future<List<ImageFormat>> fetchFormats() async {
    final List<db.ImageFormatRow> rows =
        await _db.select(_db.imageFormats).get();
    return rows.map(_mapRowToModel).toList();
  }

  /// Получить формат по id
  Future<ImageFormat?> getFormatById(int id) async {
    final row = await (_db.select(_db.imageFormats)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : _mapRowToModel(row);
  }

  /// Добавить новый формат
  Future<int> insertFormat({
    required String name,
    required String description,
    required String details,
    required String iconName,
    required String asset,
  }) {
    return _db.into(_db.imageFormats).insert(
          db.ImageFormatsCompanion.insert(
            name: name,
            description: description,
            details: details,
            iconName: iconName,
            asset: asset,
          ),
        );
  }

  /// Обновить существующий формат по id
  Future<int> updateFormat({
    required int id,
    String? name,
    String? description,
    String? details,
    String? iconName,
    String? asset,
  }) {
    return (_db.update(_db.imageFormats)..where((t) => t.id.equals(id))).write(
      db.ImageFormatsCompanion(
        name: name == null ? const Value.absent() : Value(name),
        description:
            description == null ? const Value.absent() : Value(description),
        details: details == null ? const Value.absent() : Value(details),
        iconName: iconName == null ? const Value.absent() : Value(iconName),
        asset: asset == null ? const Value.absent() : Value(asset),
      ),
    );
  }

  /// Удалить формат по id
  Future<int> deleteFormat(int id) {
    return (_db.delete(_db.imageFormats)..where((t) => t.id.equals(id))).go();
  }

  ImageFormat _mapRowToModel(db.ImageFormatRow row) {
    return ImageFormat(
      id: row.id,
      name: row.name,
      description: row.description,
      details: row.details,
      icon: _iconFromName(row.iconName),
      asset: row.asset,
    );
  }

  IconData _iconFromName(String iconName) => switch (iconName) {
        'photo_camera' => Icons.photo_camera,
        'layers' => Icons.layers,
        'gif_box' => Icons.gif_box,
        'language' => Icons.language,
        'polyline' => Icons.polyline,
        'grid_on' => Icons.grid_on,
        _ => Icons.image,
      };
}
