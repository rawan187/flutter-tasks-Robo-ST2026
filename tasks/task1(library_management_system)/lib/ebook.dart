import 'package:library_management_system/book.dart';

class Ebook extends Book {
  double fileSizeMB;

  Ebook(String title, String author, int pageCount, this.fileSizeMB) : super(title: title, author: author, pageCount: pageCount);

  @override
  void displayDetails() {
    // print('Title: $title');
    // print('Author: $author');
    // print('Page Count: $pageCount');
    // print('Status: ${isBorrowed ? "Borrowed" : "Available"}');
    super.displayDetails();
    print('File Size: $fileSizeMB MB');
  }

}