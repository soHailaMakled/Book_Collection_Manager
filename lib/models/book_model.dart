// lib/models/book_model.dart
import 'package:hive/hive.dart';

part 'book_model.g.dart';

@HiveType(typeId: 0)
class Book extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String author;

  @HiveField(3)
  String genre;

  @HiveField(4)
  int publishedYear;

  @HiveField(5)
  bool isRead;

  @HiveField(6)
  int pagesRead; // أضف هذا الحقل

  @HiveField(7)
  int totalPages; // وأيضاً هذا الحقل

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.genre,
    required this.publishedYear,
    required this.isRead,
    this.pagesRead = 0, // قيمة افتراضية
    this.totalPages = 0, // قيمة افتراضية
  });
}