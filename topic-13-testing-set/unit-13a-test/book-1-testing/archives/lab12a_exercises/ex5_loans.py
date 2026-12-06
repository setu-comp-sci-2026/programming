from ex1_library import LibraryItem, Book, DVD


class ReferenceBook(Book):
    pass                      # can be read in the library, never borrowed


def loan_days(item: LibraryItem) -> int:
    if isinstance(item, ReferenceBook):     # most specific first!
        return 0
    elif isinstance(item, Book):
        return 21
    elif isinstance(item, DVD):
        return 7
    return 14


items = [
    Book("Python Basics", 2021, "A. Murphy", 320),
    ReferenceBook("Irish Atlas", 2015, "Ordnance Team", 180),
    DVD("Space Walk", 2019, 104),
    LibraryItem("Town Map", 1998),
]
for item in items:
    days = loan_days(item)
    status = f"{days} days" if days > 0 else "reference only"
    print(f"{item.get_title()}: {status}")
