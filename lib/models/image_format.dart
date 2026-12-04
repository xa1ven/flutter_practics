import 'package:flutter/material.dart';

// Описание одного формата
class ImageFormat {
  final int id;
  final String name;
  final String description;
  final String details;
  final IconData icon;
  final String asset;

  const ImageFormat({
    required this.id,
    required this.name,
    required this.description,
    required this.details,
    required this.icon,
    required this.asset,
  });
}
