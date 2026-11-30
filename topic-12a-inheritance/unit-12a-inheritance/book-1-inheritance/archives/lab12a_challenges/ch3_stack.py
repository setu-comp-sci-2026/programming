# Before: Stack inherits from list, so ALL list methods leak through
class BadStack(list):
    def push(self, item):
        self.append(item)

bad = BadStack()
bad.push(1); bad.push(2); bad.push(3)
bad.insert(0, 99)        # allowed — breaks "last in, first out"
bad.sort(reverse=True)   # allowed too
print(bad)               # [99, 3, 2, 1]


# After: Stack HAS-A list and exposes only stack operations
class Stack:
    def __init__(self):
        self._items = []

    def push(self, item) -> None:
        self._items.append(item)

    def pop(self):
        if self.is_empty():
            raise ValueError("Stack is empty")
        return self._items.pop()

    def peek(self):
        if self.is_empty():
            raise ValueError("Stack is empty")
        return self._items[-1]

    def is_empty(self) -> bool:
        return len(self._items) == 0

    def size(self) -> int:
        return len(self._items)


s = Stack()
s.push(1); s.push(2); s.push(3)
print(s.pop(), s.peek(), s.size())   # 3 2 2
try:
    s.insert(0, 99)
except AttributeError as e:
    print(f"AttributeError: {e}")
