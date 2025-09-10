// lib/providers/update_book_provider.dart
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/book_model.dart';

class UpdateBookProvider extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();
  late Book currentBook;
  late TextEditingController titleController;
  late TextEditingController authorController;
  late TextEditingController genreController;
  late TextEditingController publishedYearController;
  late TextEditingController pagesReadController; // أضف هذا
  late TextEditingController totalPagesController; // وأيضاً هذا

  UpdateBookProvider(Book book) {
    currentBook = book;
    titleController = TextEditingController(text: book.title);
    authorController = TextEditingController(text: book.author);
    genreController = TextEditingController(text: book.genre);
    publishedYearController = TextEditingController(text: book.publishedYear.toString());
    pagesReadController = TextEditingController(text: book.pagesRead.toString()); // تهيئة المتحكم
    totalPagesController = TextEditingController(text: book.totalPages.toString()); // تهيئة المتحكم
  }

  void updateBook() {
    if (formKey.currentState!.validate()) {
      currentBook.title = titleController.text;
      currentBook.author = authorController.text;
      currentBook.genre = genreController.text;
      currentBook.publishedYear = int.parse(publishedYearController.text);
      currentBook.pagesRead = int.parse(pagesReadController.text); // تحديث الحقل
      currentBook.totalPages = int.parse(totalPagesController.text); // تحديث الحقل

      // تأكد من أن حالة القراءة (isRead) تعكس التقدم
      if (currentBook.pagesRead >= currentBook.totalPages) {
        currentBook.isRead = true;
      } else {
        currentBook.isRead = false;
      }

      currentBook.save();

      notifyListeners();
    }
  }

  void toggleIsRead() {
    currentBook.isRead = !currentBook.isRead;
    // إذا تم وضع علامة "مقروء"، قم بتحديث الصفحات لتكون مساوية للإجمالي
    if (currentBook.isRead) {
      currentBook.pagesRead = currentBook.totalPages;
      pagesReadController.text = currentBook.totalPages.toString();
    } else {
      currentBook.pagesRead = 0;
      pagesReadController.text = '0';
    }
    currentBook.save();
    notifyListeners();
  }

  @override
  void dispose() {
    titleController.dispose();
    authorController.dispose();
    genreController.dispose();
    publishedYearController.dispose();
    pagesReadController.dispose(); // إزالة المتحكم
    totalPagesController.dispose(); // إزالة المتحكم
    super.dispose();
  }
}