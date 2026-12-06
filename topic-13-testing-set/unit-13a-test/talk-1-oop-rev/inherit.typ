#import "@preview/touying:0.7.3": *
#import themes.stargazer: *
#import "@preview/numbly:0.1.0": numbly


#show: stargazer-theme.with(
  aspect-ratio: "16-9",
  config-info(
    color: rgb("#c6f1c7"),
    title: [Python Programming Fundamentals],
    subtitle: [Beyond Inheritance — Bringing OOP Together],
    author: [Programming Fundamentals Team],
    date: datetime.today(),
    institution: [SETU],
  ),
)
#show raw.where(block: true): it => block(
  fill: rgb("#dbeafe"),
  stroke: (paint: rgb("#3572A5"), thickness: 1.5pt),
  radius: 6pt,
  inset: 12pt,
  width: 100%,
  it
)

// Baseline-aligned bullet markers (theme default hangs below the text)
#set list(
  marker: (
    text(fill: rgb("#3572A5"))[•],
    text(fill: rgb("#3572A5"))[‣],
    text(fill: rgb("#3572A5"))[–],
  ),
  indent: 0.6em,
  body-indent: 0.6em,
)

#set heading(numbering: numbly("{1}.", default: "1.1"))
#title-slide()
#set page(background: none)
#outline-slide()

= Bringing OOP Together

== Last Week

Last week we learned how to reuse and extend classes.

- Inheritance models an *is-a* relationship.
- Composition models a *has-a* relationship.
- Overriding allows a subclass to change inherited behaviour.
- `super()` allows us to call the next implementation in the MRO.

Today we will see how these ideas help us design flexible software.

= Polymorphism

== Let's break it down
  #grid(
    columns: (1fr, 1fr),
    gutter: 20pt,
    align: horizon,

    [
      #image("assets/animal-polymorphism.png", width: 100%)
    ],

    [
      ```python
      animal.speak()
      ```

      #v(10pt)

      - Dog runs `speak()` and prints "Woof!"

      #v(8pt)

      - Cat runs `speak()` and prints "Meow!"

      #v(8pt)

      - Duck runs `speak()` and prints "Quack!"
    ]
  )

  #v(15pt)

  #align(center)[
    *Polymorphism = one command, many behaviours.*

    Each animal speaks in its own way.
  ]

== One operation, many forms

Polymorphism allows us to use a common operation with different types of objects, each providing its own behaviour.

#align(center)[
  #block(fill: rgb("#eaf2ff"), radius: 6pt, inset: 10pt)[*BankAccount* — `withdraw(amount)`]
  ↓
  #grid(columns: (1fr, 1fr), gutter: 12pt,
    block(fill: rgb("#e4f2e5"), radius: 6pt, inset: 10pt)[*SavingsAccount* \ Cannot withdraw beyond balance],
    block(fill: rgb("#fff0d9"), radius: 6pt, inset: 10pt)[*CurrentAccount* \ Can use an agreed overdraft],
  )
]

Same method name — different behaviour.

= Polymorphism in Our Bank

Using the account classes from last week:

```python
accounts = [
    SavingsAccount("S001", "Alice", 100, 0.03),
    CurrentAccount("C001", "Bob", 100, 500)
]

for acc in accounts:
    try:
        acc.withdraw(150)
    except ValueError as error:
        print(error)
    print(acc.get_balance())
```

*Predict:* What will happen to each account?

= Which Method Runs?

#table(columns: (1fr, 1fr, 1fr), inset: 8pt, stroke: 0.5pt,
  [*Object*], [*Withdrawal*], [*Final balance*],
  [SavingsAccount], [Rejected], [€100],
  [CurrentAccount], [Accepted], [−€50],
)

- SavingsAccount uses the inherited withdrawal behaviour.
- CurrentAccount uses its overridden method.
- Python selects the implementation using the actual object's class and MRO.

The loop does not need to check the type of account.

= Why Is This Useful?

Imagine we introduce a StudentAccount or BusinessAccount.

```python
for acc in accounts:
    print(acc)
    print(acc.get_owner())
```

We can use the same loop with new account types that support these operations.

- Less duplicated code.
- Fewer type-specific conditions.
- Easier to extend and maintain.



= Duck Typing

== Python does not require a shared parent class

#slide(title: [Duck Typing])[
  #align(center)[
    _"If it walks like a duck and quacks like a duck..."_
  ]

  #v(8pt)

  #grid(
    columns: (1fr, 1fr),
    gutter: 20pt,

    [
      #align(center)[
        #image("assets/duck.png", height: 85pt)
      ]

      ```python
      class Duck:
          def speak(self):
              return "Quack"
      ```
    ],

    [
      #align(center)[
        #image("assets/robotduck.png", height: 85pt)
      ]

      ```python
      class RobotDuck:
          def speak(self):
              return "Beep Quack"
      ```
    ]
  )

  #v(8pt)

  #block(fill: rgb("#eaf2ff"), inset: 12pt, radius: 6pt)[
    Both classes support `speak()` even though neither
    inherits from the other.

    *What matters is what an object can do,
    rather than what type of object it is.*
  ]
]

= Duck Typing in Action

```python
def make_speak(obj):
    print(obj.speak())

make_speak(Duck())       # Quack
make_speak(RobotDuck())  # Beep Quack
```

Python attempts the requested operation rather than requiring a particular declared type.

What happens if we call `make_speak(42)`?

#pause
An `AttributeError` — an integer has no `speak()` method.

#slide(title: [Why is Duck Typing Useful?])[
  Duck typing allows us to write flexible, reusable code
  without depending on specific classes.

  ```python
  def make_speak(obj):
      print(obj.speak())

  make_speak(Duck())       # Quack
  make_speak(RobotDuck())  # Beep Quack
  ```

  *Benefits:*

  - *Flexibility:* Different types of objects can be used
    interchangeably.
  - *Reusability:* We can use the same function with
    many different classes.
  - *Extensibility:* We can introduce new classes without
    changing our existing function.
  - *Less complexity:* No need for unnecessary inheritance
    or explicit type checking.

  #block(fill: rgb("#eaf2ff"), inset: 10pt, radius: 6pt)[
    #align(center)[
      *Focus on what an object can do, rather than what it is.*
    ]
  ]
]
= Abstract Classes

== What is an abstract class?

Imagine every account must provide a method to calculate annual charges, but each account type calculates them differently.

```python
from abc import ABC, abstractmethod

class BankAccount(ABC):
    @abstractmethod
    def calculate_charges(self):
        pass
```

This is a separate, simplified design example. A concrete subclass must implement the abstract method before we can instantiate it (unless it inherits a concrete implementation).

An abstract class can define a contract for its subclasses.

= Multiple Inheritance

== What is multiple inheritance?

Python allows a class to inherit from more than one parent.

```python
class Printer:
    def print_document(self):
        print("Printing...")

class Scanner:
    def scan_document(self):
        print("Scanning...")

class MultiFunctionPrinter(Printer, Scanner):
    pass
```

What if both parents define `start()`?


#slide(title: [Method Resolution Order (MRO)])[
  What happens when two parent classes contain a method
  with the same name?

  ```python
  class Printer:
      def start(self):
          print("Starting printer")

  class Scanner:
      def start(self):
          print("Starting scanner")

  class MultiFunctionPrinter(Printer, Scanner):
      pass

  machine = MultiFunctionPrinter()
  machine.start()
  ```

  *Which `start()` method will be executed?*

  #block(fill: rgb("#eaf2ff"), inset: 10pt, radius: 6pt)[
    The Method Resolution Order (MRO) determines the order
    in which Python searches classes for a method.
  ]
]

#slide(title: [Understanding the Search Order])[
  We can inspect the Method Resolution Order using `__mro__`.

  ```python
  for cls in MultiFunctionPrinter.__mro__:
      print(cls.__name__)
  ```

  #block(fill: rgb("#eaf2ff"), inset: 10pt, radius: 6pt)[
    #align(center)[
      MultiFunctionPrinter → Printer → Scanner → object
    ]
  ]

  - Python searches the classes in this order.
  - It stops when it finds the required method.
  - In our example, `Printer.start()` is executed.
  - `super()` also follows the Method Resolution Order.

  *Will the output change if we change the order of inheritance:*

  ```python
  class MultiFunctionPrinter(Scanner, Printer):
      pass

  machine = MultiFunctionPrinter()
  machine.start()
  ```
]
= The Four Pillars of OOP

#grid(columns: (1fr, 1fr), gutter: 10pt,
  block(fill: rgb("#eaf2ff"), radius: 6pt, inset: 10pt)[*Encapsulation* \ Manage access to data. \ Example: validated account methods and properties.],
  block(fill: rgb("#e4f2e5"), radius: 6pt, inset: 10pt)[*Abstraction* \ Hide unnecessary details. \ Example: call `deposit()` without knowing its implementation.],
  block(fill: rgb("#fff0d9"), radius: 6pt, inset: 10pt)[*Inheritance* \ Reuse and extend classes. \ Example: SavingsAccount is a BankAccount.],
  block(fill: rgb("#eae4fa"), radius: 6pt, inset: 10pt)[*Polymorphism* \ Common operations, different behaviour. \ Example: different withdrawal rules.],
)

= When Should We Use OOP?

- When data and behaviour naturally belong together.
- When we need to manage many related objects.
- When a common interface makes different objects easier to use.

Not every problem needs inheritance or even a class. A simple function may be the best solution.

#block(fill: rgb("#eaf2ff"), inset: 12pt, radius: 6pt)[
  Good design is not about using as many classes as possible. It is about making our code understandable, maintainable, testable and easy to extend.
]

= From Good Design to Good Testing


- Does each account behave as expected?
- Does an overridden method still respect the intended contract?
- Can we change our implementation without breaking existing behaviour?



#slide(title: none, header: none, footer: none, align: center + horizon)[
  #text(size: 2em, weight: "bold")[Thanks for Watching — Any questions?]
]
