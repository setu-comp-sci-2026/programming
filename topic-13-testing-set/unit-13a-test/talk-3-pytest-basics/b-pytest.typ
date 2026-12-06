#import "@preview/touying:0.7.3": *
#import themes.stargazer: *
#import "@preview/numbly:0.1.0": numbly


#show: stargazer-theme.with(
  aspect-ratio: "16-9",
  config-info(
    color: rgb("#c6f1c7"),
    title: [Python Programming Fundamentals],
    subtitle: [Introduction to Pytest],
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


= Our Testing Toolkit

- `assert`: a Python statement for checking a condition.
- `unittest`: testing framework included with Python.
- `pytest`: third-party framework with simple test functions and useful failure reports.
- VS Code Testing view: discover and run tests using the Python extension.

We will use pytest today. Documentation: #link("https://docs.pytest.org/")[docs.pytest.org].

= Install Pytest

```sh
python -m pip install pytest
python -m pytest --version
```
- Run commands in the terminal, not inside a Python file.
- On macOS/Linux use `python3` if that is your interpreter command.
- Select the correct interpreter in VS Code.


= A First Assertion

```python
def add(a, b):
    return a + b

assert add(2, 3) == 5
```
- If the expression is true, execution continues.
- If false, Python raises AssertionError.
- Assertions are for checking expectations, not validating user input in production code.

= Our First Pytest Test

```python
from bank_account import BankAccount

def test_deposit():
    account = BankAccount("A001", "Alice", 100)
    account.deposit(50)
    assert account.balance == 150
```
Save in `test_bank_account.py`. No test class is required.

= Arrange, Act, Assert

```python
def test_deposit():
    # Arrange: prepare the object
    account = BankAccount("A001", "Alice", 100)
    # Act: perform the operation
    account.deposit(50)
    # Assert: check the outcome
    assert account.balance == 150
```
Each test should have a clear purpose and independent starting state.

= Run and Discover Tests

```sh
python -m pytest -v
python -m pytest test_bank_account.py -v
```
- Run from the project folder.
- Name files `test_*.py` and functions `test_*`.
- Pytest discovers tests and reports pass/fail results.
- VS Code: Python: Configure Tests → pytest → project folder.

= Read a Failure Report

#text(size: 15pt)[Illustrative output after deliberately breaking deposit:]
```text
FAILED test_bank_account.py::test_deposit
    assert account.balance == 150
E   assert 100 == 150
```
- Expected: 150; actual: 100.
- Read the failing assertion and traceback.
- Investigate the implementation, then restore it and rerun.
- Do not change the expected result simply to make the test pass.

= Test a Boundary

```python
def test_withdraw_entire_balance():
    account = BankAccount("A001", "Alice", 100)
    account.withdraw(100)
    assert account.balance == 0
```
Why is withdrawing exactly the available balance a useful boundary case?

= Testing Exceptions

```python
import pytest

def test_overdraw():
    account = BankAccount("A001", "Alice", 100)
    with pytest.raises(ValueError):
        account.withdraw(101)
    assert account.balance == 100
```
The test fails if the expected exception is not raised. Also check that rejected operations do not alter state.

= Testing Properties

```python
def test_blank_name():
    account = BankAccount("A001", "Alice", 100)
    with pytest.raises(ValueError):
        account.name = "   "
    assert account.name == "Alice"
```
Test the public property rather than `_name`. The implementation may change later.

= Testing Our Bank Collection

```python
from bank import Bank

def test_duplicate_account():
    bank = Bank()
    account = BankAccount("A001", "Alice", 100)
    assert bank.add_account(account) is True
    assert bank.add_account(account) is False
    assert len(bank.accounts) == 1
```
Test the return value AND the resulting collection.

= Testing Our Expert System

```python
from rule import Rule

def test_rule_matches():
    rule = Rule({"power_on": "yes",
                 "display_on": "no"}, "Check monitor")
    answers = {"power_on": "yes", "display_on": "no"}
    assert rule.matches(answers) is True
```
No menu, input or JSON file is needed to test this logic.

= A Negative Rule Test

```python
def test_rule_missing_answer():
    rule = Rule({"power_on": "yes",
                 "display_on": "no"}, "Check monitor")
    assert rule.matches({"power_on": "yes"}) is False
```
What would happen if `matches()` returned True inside its loop?

= Testing the Recommendation Engine

```python
from troubleshooter import Troubleshooter

def test_recommendation():
    system = Troubleshooter()
    system.rules.append(Rule({"power_on": "no"},
                             "Check cable"))
    assert system.recommend({"power_on": "no"}) == "Check cable"
```
Also test no matching rule and overlapping rules (first match wins).

= Live Coding Challenge

- Write a test for a negative deposit.
- Write a test for finding a missing account.
- Write a test for a rule with one incorrect answer.
- Run the tests; deliberately introduce one bug and rerun.
- Restore the code and confirm the tests pass.

Use the chat to explain what each test proves.

= Questions?

#align(center + horizon)[#text(size: 1.6em, weight: "bold")[Thanks for watching — any questions?]]
