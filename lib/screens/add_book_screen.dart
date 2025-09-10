import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/add_book_provider.dart';
import '../utils/genres.dart'; // Import the genres list

class AddBookScreen extends StatelessWidget {
  const AddBookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Book'),
        centerTitle: true,
      ),
      body: Consumer<AddBookProvider>(
        builder: (context, provider, child) {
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
                    validator: (value) => value == null ? 'Please select a genre' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: provider.publishedYearController,
                    decoration: const InputDecoration(labelText: 'Published Year'),
                    keyboardType: TextInputType.number,
                    validator: (value) => value!.isEmpty ? 'Please enter the year' : null,
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () {
                      provider.saveBook(context);
                      Navigator.of(context).pop();
                    },
                    child: const Text('Save Book'),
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