public class Main { 

    public static void main(String[] args) {

        Library library = new Library();

        Book book1 = new Book("Code", "Robert Martin", "111", 3);
        Book book2 = new Book("Java", "Joshua Bloch", "222", 2);

        library.addBook(book1);
        library.addBook(book2);

        Reader reader1 = new Reader("alise", 1);
        Reader reader2 = new Reader("bob", 2);

        library.registerReader(reader1);
        library.registerReader(reader2);

        library.lendBook("111", 1);
        library.lendBook("111", 2);
        library.lendBook("111", 2);
        library.lendBook("111", 2); 

        library.returnBook("111");

        library.removeBook("222");
        library.removeReader(1);
    }
}



public class Book {
    private String title;
    private String author;
    private String isbn;
    private int copies;

    public Book(String title, String author, String isbn, int copies) {
        this.title = title;
        this.author = author;
        this.isbn = isbn;
        this.copies = copies;
    }

    public String getIsbn() {
        return isbn;
    }

    public int getCopies() {
        return copies;
    }

    public void decreaseCopies() {
        if (copies > 0) {
            copies--;
        }
    }

    public void increaseCopies() {
        copies++;
    }

    @Override
    public String toString() {
        return "Book{" +
                "title='" + title + '\'' +
                ", author='" + author + '\'' +
                ", isbn='" + isbn + '\'' +
                ", copies=" + copies +
                '}';
    }
}


public class Reader {
    private String name;
    private int readerId;

    public Reader(String name, int readerId) {
        this.name = name;
        this.readerId = readerId;
    }

    public int getReaderId() {
        return readerId;
    }

    @Override
    public String toString() {
        return "Reader{" +
                "name='" + name + '\'' +
                ", readerId=" + readerId +
                '}';
    }
}


import java.util.ArrayList;
import java.util.List;

public class Library {

    private List<Book> books = new ArrayList<>();
    private List<Reader> readers = new ArrayList<>();

    public void addBook(Book book) {
        books.add(book);
        System.out.println("Книга добавлена: " + book);
    }

    public void removeBook(String isbn) {
        books.removeIf(book -> book.getIsbn().equals(isbn));
        System.out.println("Книга с ISBN " + isbn + " удалена");
    }

    public void registerReader(Reader reader) {
        readers.add(reader);
        System.out.println("Читатель зарегистрирован: " + reader);
    }

    public void removeReader(int readerId) {
        readers.removeIf(reader -> reader.getReaderId() == readerId);
        System.out.println("Читатель с ID " + readerId + " удалён");
    }

    public void lendBook(String isbn, int readerId) {
        Book book = findBook(isbn);
        Reader reader = findReader(readerId);

        if (book == null) {
            System.out.println("Книга не найдена");
            return;
        }

        if (reader == null) {
            System.out.println("Читатель не найден");
            return;
        }

        if (book.getCopies() > 0) {
            book.decreaseCopies();
            System.out.println("Книга выдана читателю " + readerId);
        } else {
            System.out.println("Нет доступных экземпляров книги");
        }
    }

    public void returnBook(String isbn) {
        Book book = findBook(isbn);
        if (book != null) {
            book.increaseCopies();
            System.out.println("Книга возвращена");
        }
    }

    private Book findBook(String isbn) {
        for (Book book : books) {
            if (book.getIsbn().equals(isbn)) {
                return book;
            }
        }
        return null;
    }

    private Reader findReader(int readerId) {
        for (Reader reader : readers) {
            if (reader.getReaderId() == readerId) {
                return reader;
            }
        }
        return null;
    }
}

