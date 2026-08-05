import 'dart:io';

import 'package:library_management_system/book.dart';
import 'package:library_management_system/ebook.dart';
// import 'package:library_management_system/library_management_system.dart' as library_management_system;
import 'package:library_management_system/printedBook.dart';

Book? findBook(List<Book> books, String title) {
  for (var book in books) {
    if (book.title.toLowerCase() == title.toLowerCase()) {
      return book;
    }
  }
  return null;
}

void main(List<String> arguments) {
  List<Book> books = [
    Printedbook('The Great Gatsby', 'F. Scott Fitzgerald', 180, 300),
    Ebook('1984', 'George Orwell', 328, 1.5),
    Printedbook('To Kill a Mockingbird', 'Harper Lee', 281, 400),
    Ebook('The Catcher in the Rye', 'J.D. Salinger', 214, 2.0),
  ];
  int choice ;
  do {
    print('\n===== Library Management System =====\n');
    print ('1. Add a new book to the library.');
    print ('2. Remove a book from the library.');
    print ('3. Borrow a book if available.');
    print ('4. Return a book if borrowed.');
    print ('5. Display all book titles.');
    print ('6. Exit the program.');

    print ('Enter your choice:');
    String? input = stdin.readLineSync();
    choice = int.parse(input!);

    if(choice == 1){
      print('Enter book title:');
      String? title = stdin.readLineSync();
      print('Enter book author:');
      String? author = stdin.readLineSync();
      print('Enter page count:');
      int pageCount = int.parse(stdin.readLineSync()!);
      print('Is it an ebook or printed book? (e/p)');
      String? type = stdin.readLineSync();
      if(type == 'e'){
        print('Enter file size in MB:');
        double fileSizeMB = double.parse(stdin.readLineSync()!);
        books.add(Ebook(title!, author!, pageCount, fileSizeMB));
        print('"$title" has been added to the library as an ebook.');
      }else if(type == 'p'){
        print('Enter weight in grams:');
        double weightInGrams = double.parse(stdin.readLineSync()!);
        books.add(Printedbook(title!, author!, pageCount, weightInGrams));
        print('"$title" has been added to the library as a printed book.');
      }
    }

    //if not found print book not found
    else if(choice == 2){
      print('Enter book title to remove:');
      String? title = stdin.readLineSync();
      Book? bookToRemove = findBook(books, title!);
      if(bookToRemove != null){
        books.remove(bookToRemove);
        print('"$title" has been removed from the library.');
      }else{
        print('Book not found.');
      }
    }

    else if(choice == 3){
      print('Enter book title to borrow:');
      String? title = stdin.readLineSync();
      Book? bookToBorrow= findBook(books, title!);
      
      if(bookToBorrow != null){
        bookToBorrow.borrowBook();
      }
      else{
        print('Book not found.');
      } 
    }

    else if(choice == 4){
      print('Enter book title to return:');
      String? title = stdin.readLineSync();
      Book? bookToReturn= findBook(books, title!);
      if(bookToReturn != null){
        bookToReturn.returnBook();
      }else{
        print('Book not found.');
      }
    }

    else if(choice == 5){
      if (books.isEmpty) {
        print('No books in the library.');
      } else {
        for (Book book in books) {
          book.displayDetails();
          print('');
        }
      }
    }

    else if (choice == 6) {
      print('Goodbye!');
    }

    else {
      print('Invalid choice.');
    }

  }while (choice != 6);
  // print('Hello world: ${library_management_system.calculate()}!');
}
