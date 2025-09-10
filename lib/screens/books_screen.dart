import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/books_provider.dart';
import '../providers/update_book_provider.dart';
import 'add_book_screen.dart';
import 'update_book_screen.dart';
import '../models/book_model.dart';

class BooksScreen extends StatelessWidget {
  const BooksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Collection'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Search for a book',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) {
                Provider.of<BooksProvider>(context, listen: false).setSearchTerm(value);
              },
            ),
          ),
          Expanded(
            child: Consumer<BooksProvider>(
              builder: (context, provider, _) {
                final books = provider.filteredBooks;

                if (books.isEmpty) {
                  return const Center(
                    child: Text(
                      'No books found!',
                      style: TextStyle(fontSize: 20, color: Colors.grey),
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: books.length,
                  itemBuilder: (context, index) {
                    final book = books[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                      child: Card(
                        elevation: 4,
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(16.0),
                          title: Text(
                            book.title,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          subtitle: Text(
                            '${book.author} (${book.publishedYear})',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          leading: Icon(
                            book.isRead ? Icons.book_rounded : Icons.menu_book,
                            color: book.isRead ? const Color(0xFF5E8B7E) : const Color(0xFFC06C84),
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.redAccent),
                            onPressed: () {
                              provider.deleteBook(book.id);
                            },
                          ),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => ChangeNotifierProvider(
                                  create: (_) => UpdateBookProvider(book),
                                  child: const UpdateBookScreen(),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const AddBookScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}