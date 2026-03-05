class Book {
  String title;
  String author;
  int pages;
  String isbn;
  static int bookCount=0;

  // Constructor (fixed order for clarity)
  Book(this.title, this.author, this.pages, this.isbn);

  //named constructior
  Book.isLong(this.title,this.author,this.isbn):pages=50;

  // Method: read
  void read(int page) {
    print("You are now on page $page");
  }

  // Method: bookmark
  void bookmark(int page) {
    print("Bookmarked at page $page.");
  }

  // Method: getInfo
  void getInfo() {
    print("Title: $title");
    print("Author: $author");
    print("Pages: $pages");
    print("ISBN: $isbn");
  }

  static void increment(){bookCount++;}

}

void main() {
  // Dummy values
  Book book1 = Book(
    "Atomic Habits",
    "Aayush shrestha",
    320,
    "123-456-789",
  );
  Book.increment();

  Book boook2=Book.isLong("my book","aayush","16-16-2026");
  boook2.getInfo();
  Book.increment();

  // var book1=Book();

  // Using all methods
  book1.getInfo();
  book1.read(50);
  book1.bookmark(50);
}