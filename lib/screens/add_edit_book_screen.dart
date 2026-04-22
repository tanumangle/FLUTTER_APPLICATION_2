import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/book_provider.dart';

class AddEditBookScreen extends StatelessWidget {
  const AddEditBookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = TextEditingController();
    final a = TextEditingController();
    final i = TextEditingController();
    final q = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Add Book")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: t, decoration: const InputDecoration(labelText: "Title")),
            TextField(controller: a, decoration: const InputDecoration(labelText: "Author")),
            TextField(controller: i, decoration: const InputDecoration(labelText: "ISBN")),
            TextField(controller: q, decoration: const InputDecoration(labelText: "Quantity")),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                int quantity = int.tryParse(q.text) ?? 0;
                context.read<BookProvider>().addBook(
                      t.text,
                      a.text,
                      i.text,
                      quantity,
                    );
                Navigator.pop(context);
              },
              child: const Text("Save"),
            )
          ],
        ),
      ),
    );
  }
}