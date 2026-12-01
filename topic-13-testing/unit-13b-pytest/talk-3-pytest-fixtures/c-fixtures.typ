#import "@preview/touying:0.7.3": *
#import themes.stargazer: *
#import "@preview/numbly:0.1.0": numbly


#show: stargazer-theme.with(
  aspect-ratio: "16-9",
  config-info(
    color: rgb("#c6f1c7"),
    title: [Python Programming Fundamentals],
    subtitle: [Pytest Fixtures and Advanced Features],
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
#outline-slide()


= Repeated Setup in Our Tests

```python
def test_deposit():
    account = BankAccount("A001", "Alice", 100)
    account.deposit(50)
    assert account.balance == 150

def test_initial_balance():
    account = BankAccount("A001", "Alice", 100)
    assert account.balance == 100
```
- Both tests create the same starting object.
- Can we reuse the Arrange code without sharing a mutable object?

= Introducing Pytest Fixtures

```python
import pytest
from bank_account import BankAccount

@pytest.fixture
def account():
    return BankAccount("A001", "Alice", 100)

def test_deposit(account):
    account.deposit(50)
    assert account.balance == 150
```
Pytest calls the fixture automatically when a test requests it by name.

= Fixtures and Test Isolation

#grid(columns: (1fr, 1fr), gutter: 15pt,
  block(fill: rgb("#eaf2ff"), inset: 10pt)[*Test 1*

  Fixture creates account (€100)

  ↓ Deposit €50

  Assert balance is €150],
  block(fill: rgb("#e6f7ef"), inset: 10pt)[*Test 2*

  Fixture creates a new account (€100)

  ↓ Check initial balance

  Assert balance is €100],
)
- By default, each requesting test gets its own fixture result.
- One test should not depend on changes made by another.
- Think of resetting equipment before each science experiment.

= Fixtures and Arrange, Act, Assert

```python
@pytest.fixture
def account():
    return BankAccount("A001", "Alice", 100)  # Arrange

def test_withdraw(account):
    account.withdraw(40)                      # Act
    assert account.balance == 60              # Assert
```
- The fixture provides the starting state.
- The test still describes the operation and expected result.
- DRY: Don't Repeat Yourself.

= Fixture Scope

#table(columns: (1fr, 2fr), inset: 6pt,
  [*Scope*], [*Lifetime*],
  [function (default)], [One test],
  [class], [One test class],
  [module], [One test module],
  [package], [One test package],
  [session], [One testing session],
)
Use the default scope for our mutable BankAccount objects. Wider scopes can share state between tests.

= Setup and Teardown

```python
@pytest.fixture
def account():
    print("Setting up test")
    account = BankAccount("A001", "Alice", 100)
    yield account
    print("Cleaning up after test")
```
- Before `yield`: setup.
- At `yield`: provide the object to the test.
- After `yield`: teardown, even if the test fails.
- Useful for files and connections; our BankAccount needs no explicit cleanup.

= JUnit and Pytest: Similar Ideas

#table(columns: (1fr, 1.7fr), inset: 6pt,
  [*JUnit 5*], [*Pytest equivalent idea*],
  [`@BeforeEach`], [Function-scoped fixture],
  [`@BeforeAll`], [Class-scoped fixture],
  [`@AfterEach`], [After yield in function-scoped fixture],
  [`@AfterAll`], [After yield in class-scoped fixture],
  [`@Test`], [Function named test],
  [`assertEquals`], [`assert`],
  [`assertThrows`], [`pytest.raises()`],
)
Fixtures are requested by name; they are not automatically used by every test unless configured to be.

= Predict: Will Both Tests Pass?

```python
def test_deposit(account):
    account.deposit(50)
    assert account.balance == 150

def test_initial_balance(account):
    assert account.balance == 100
```
- Assume our default fixture creates an account with €100.
- Would the answer change if we shared one account across both tests?
- Why should tests pass regardless of execution order?

= Shared Fixtures: conftest.py

```python
# conftest.py (in the test folder)
import pytest
from bank_account import BankAccount

@pytest.fixture
def account():
    return BankAccount("A001", "Alice", 100)
```
Tests in this folder and its subfolders can request `account` without importing the fixture.

= Parametrised Rule Tests

```python
import pytest
from rule import Rule

@pytest.mark.parametrize("answer, expected", [
    ("no", True), ("yes", False), (None, False)
])
def test_power_rule(answer, expected):
    rule = Rule({"power_on": "no"}, "Check cable")
    assert rule.matches({"power_on": answer}) is expected
```
Pytest runs one test per row.

= Coverage: An Optional Tool

```sh
python -m pip install pytest-cov
python -m pytest --cov=bank_account --cov-report=term-missing
```
- Coverage shows which executable lines ran during testing.
- Use missing lines to identify possible gaps.
- High coverage does not guarantee good tests or correct code.

= Assignment 2: What Should I Test?

- Matching rules: all conditions match, one fails, missing answer.
- Recommendation: first match, no match, overlapping rules.
- CRUD: duplicates, missing keys, invalid updates.
- Persistence: save/load round trip and missing or damaged files (use temporary test files, not real data).
- Menu: manually test invalid choices and complete consultations.

Choose tests that reflect your own requirements.

= Takeaway: Own Your Solution

- Tests help you evaluate suggested changes, including AI-generated code.
- A passing test suite is evidence, not a guarantee.
- Keep tests small, meaningful and repeatable.
- Understand why each test exists and what it checks.

*Working code is a starting point. Tested, understood code is a stronger solution.*

= Questions?

#align(center + horizon)[#text(size: 1.6em, weight: "bold")[Thanks for watching — any questions?]]
