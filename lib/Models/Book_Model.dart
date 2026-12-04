class BookModel {
  List<dynamic> books;

  BookModel({required this.books});

  factory BookModel.FromJSON(List<dynamic> json) {
    return BookModel(books: json);
  }
}
