import 'package:flutter/material.dart';
import '../models/book_model.dart';

class BookProvider with ChangeNotifier {
  List<Book> _books = [];

  List<Book> get books => _books;

  void addBook(String title, String author, String isbn, int quantity) {
    _books.add(Book(
      title: title,
      author: author,
      isbn: isbn,
      quantity: quantity,
    ));
    notifyListeners();
  }

  void deleteBook(int index) {
    _books.removeAt(index);
    notifyListeners();
  }

  void toggleIssue(int index) {
    _books[index].issued = !_books[index].issued;
    notifyListeners();
  }
}