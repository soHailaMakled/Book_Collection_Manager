import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/book_model.dart';
import '../providers/update_book_provider.dart';
import '../utils/genres.dart'; // Import the genres list

class UpdateBookScreen extends StatelessWidget {
  const UpdateBookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Book Details'),
        centerTitle: true,
      ),
      body: Consumer<UpdateBookProvider>(
        builder: (context, provider, _) {
          final progress = provider.currentBook.totalPages > 0
              ? (provider.currentBook.pagesRead / provider.currentBook.totalPages)
              : 0.0;

          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: provider.formKey,
              child: ListView(
                children: [
                  TextFormField(
                    controller: provider.titleController,
                    decoration: const InputDecoration(labelText: 'Title'),
                    validator: (value) => value!.isEmpty ? 'Please enter the title' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: provider.authorController,
                    decoration: const InputDecoration(labelText: 'Author'),
                    validator: (value) => value!.isEmpty ? 'Please enter the author' : null,
                  ),
                  const SizedBox(height: 16),
                  // Dropdown for genres
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(labelText: 'Genre'),
                    value: provider.genreController.text.isNotEmpty && bookGenres.contains(provider.genreController.text)
                        ? provider.genreController.text
                        : null,
                    items: bookGenres.map((String genre) {
                      return DropdownMenuItem<String>(
                        value: genre,
                        child: Text(genre),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      if (newValue != null) {
                        provider.genreController.text = newValue;
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: provider.publishedYearController,
                    decoration: const InputDecoration(labelText: 'Published Year'),
                    keyboardType: TextInputType.number,
                    validator: (value) => value!.isEmpty ? 'Please enter the year' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: provider.pagesReadController,
                    decoration: const InputDecoration(labelText: 'Pages Read'),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value!.isEmpty) return 'Please enter pages read';
                      if (int.parse(value) > int.parse(provider.totalPagesController.text)) {
                        return 'Pages read cannot exceed total pages';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: provider.totalPagesController,
                    decoration: const InputDecoration(labelText: 'Total Pages'),
                    keyboardType: TextInputType.number,
                    validator: (value) => value!.isEmpty ? 'Please enter total pages' : null,
                  ),
                  const SizedBox(height: 30),
                  LinearProgressIndicator(
                    value: progress,
                    backgroundColor: const Color(0xFFEFEFEF),
                    color: const Color(0xFFC06C84),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${(progress * 100).toStringAsFixed(0)}% Complete',
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      provider.updateBook();
                      Navigator.of(context).pop();
                    },
                    child: const Text('Save Changes'),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        provider.currentBook.isRead ? 'Status: Read' : 'Status: Unread',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(width: 10),
                      Switch(
                        value: provider.currentBook.isRead,
                        onChanged: (value) {
                          provider.toggleIsRead();
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}