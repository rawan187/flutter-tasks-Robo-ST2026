class Book {
  String title;
  String author;
  int pageCount;
  bool _isBorrowed = false;

  Book({
    required this.title,
    required this.author,
    required this.pageCount,
  }) 
  {
    _isBorrowed = false;
  }

  bool get isBorrowed => _isBorrowed;

  void borrowBook() {
    if (!_isBorrowed) {
      _isBorrowed = true;
      print('You have borrowed "$title" by $author.');
    } else {
      print('"$title" is already borrowed.');
    }
  }

  void returnBook() {
    if (_isBorrowed) {
      _isBorrowed = false;
      print('You have returned "$title" by $author.');
    } else {
      print('"$title" was not borrowed.');
    }
  }

  void displayDetails() {
    print('Title: $title');
    print('Author: $author');
    print('Page Count: $pageCount');
    print('Status: ${isBorrowed ? "Borrowed" : "Available"}');
  }

 @override
  String toString() {
    return 'Title: $title\n'
        'Author: $author\n'
        'Page Count: $pageCount\n'
        'Status: ${isBorrowed ? "Borrowed" : "Available"}';
  }
}