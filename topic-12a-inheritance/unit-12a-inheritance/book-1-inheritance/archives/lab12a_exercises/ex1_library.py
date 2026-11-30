class LibraryItem:
    def __init__(self, title: str, year: int):
        if not title.strip():
            raise ValueError("Title cannot be blank")
        self._title = title.strip()
        self._year = year

    def get_title(self) -> str:
        return self._title

    def get_year(self) -> int:
        return self._year

    def __str__(self) -> str:
        return f"{self._title} ({self._year})"


class Book(LibraryItem):
    def __init__(self, title: str, year: int, author: str, pages: int):
        super().__init__(title, year)
        if pages <= 0:
            raise ValueError("Pages must be positive")
        self._author = author
        self._pages = pages

    def get_author(self) -> str:
        return self._author

    def __str__(self) -> str:
        return f"Book: {self._title} by {self._author} ({self._year}), {self._pages} pages"


class DVD(LibraryItem):
    def __init__(self, title: str, year: int, runtime: int):
        super().__init__(title, year)
        if runtime <= 0:
            raise ValueError("Runtime must be positive")
        self._runtime = runtime

    def get_runtime(self) -> int:
        return self._runtime

    def __str__(self) -> str:
        return f"DVD: {self._title} ({self._year}), {self._runtime} min"


if __name__ == "__main__":
    items = [
        Book("Python Basics", 2021, "A. Murphy", 320),
        DVD("Space Walk", 2019, 104),
        LibraryItem("Town Map", 1998),
    ]
    for item in items:
        print(item)
    print([item.get_title() for item in items])
    try:
        Book("Empty", 2020, "Nobody", 0)
    except ValueError as e:
        print(f"Error: {e}")
