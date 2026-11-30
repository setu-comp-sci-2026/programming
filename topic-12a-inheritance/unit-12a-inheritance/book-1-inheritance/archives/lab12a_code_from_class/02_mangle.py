class Parent:
    def __init__(self, balance):
        self.__balance = balance

class Child(Parent):
    def show(self):
        return self.__balance

try:
    print(Child(100).show())
except AttributeError as e:
    print(f"AttributeError: {e}")
