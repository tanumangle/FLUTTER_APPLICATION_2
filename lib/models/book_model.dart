class Book {
  String title;
  String author;
  String isbn;
  int quantity;
  bool issued;

  Book({
    required this.title,
    required this.author,
    required this.isbn,
    required this.quantity,
    this.issued = false,
  });
}