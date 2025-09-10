// lib/providers/add_book_provider.dart
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import '../models/book_model.dart';
import 'books_provider.dart';

class AddBookProvider extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final authorController = TextEditingController();
  final genreController = TextEditingController();
  final publishedYearController = TextEditingController();
  final totalPagesController = TextEditingController(); // أضف هذا
  final pagesReadController = TextEditingController(text: '0'); // وهذا

  void saveBook(BuildContext context) {
    if (formKey.currentState!.validate()) {
      final String uniqueId = DateTime.now().millisecondsSinceEpoch.toString();

      final newBook = Book(
        id: uniqueId,
        title: titleController.text,
        author: authorController.text,
        genre: genreController.text,
        publishedYear: int.parse(publishedYearController.text),
        isRead: false,
        pagesRead: int.parse(pagesReadController.text), // استخدم الحقل الجديد
        totalPages: int.parse(totalPagesController.text), // استخدم الحقل الجديد
      );

      final bookBox = Hive.box<Book>('booksBox');
      bookBox.put(newBook.id, newBook);

      Provider.of<BooksProvider>(context, listen: false).refreshBooks();

      titleController.clear();
      authorController.clear();
      genreController.clear();
      publishedYearController.clear();
      totalPagesController.clear(); // مسح الحقول بعد الحفظ
      pagesReadController.text = '0';

      notifyListeners();
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    authorController.dispose();
    genreController.dispose();
    publishedYearController.dispose();
    totalPagesController.dispose(); // إزالة المتحكم
    pagesReadController.dispose(); // إزالة المتحكم
    super.dispose();
  }
}