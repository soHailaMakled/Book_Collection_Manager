import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/book_model.dart';

class BooksProvider extends ChangeNotifier {
  final _bookBox = Hive.box<Book>('booksBox');
  String _searchTerm = '';

  void setSearchTerm(String term) {
    _searchTerm = term;
    notifyListeners();
  }

  void refreshBooks() {
    notifyListeners();
  }

  List<Book> get filteredBooks {
    if (_searchTerm.isEmpty) {
      return _bookBox.values.toList();
    } else {
      final searchTermLower = _searchTerm.toLowerCase();
      return _bookBox.values.where((book) {
        return book.title.toLowerCase().contains(searchTermLower) ||
            book.author.toLowerCase().contains(searchTermLower) ||
            book.genre.toLowerCase().contains(searchTermLower);
      }).toList();
    }
  }

  void deleteBook(String id) {
    _bookBox.delete(id);
    notifyListeners();
  }
}