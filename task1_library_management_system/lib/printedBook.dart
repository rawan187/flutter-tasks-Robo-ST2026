import 'package:library_management_system/book.dart';

class Printedbook extends Book{
  double weightInGrams;

  Printedbook(String title, String author, int pageCount, this.weightInGrams) : super(title: title, author: author, pageCount: pageCount);
  @override
  void displayDetails() {
    super.displayDetails();
    print('Weight: $weightInGrams grams');
  }

}