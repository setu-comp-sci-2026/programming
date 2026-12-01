#import "@preview/touying:0.7.3": *
#import themes.stargazer: *
#import "@preview/numbly:0.1.0": numbly


#show: stargazer-theme.with(
  aspect-ratio: "16-9",
  config-info(
    color: rgb("#c6f1c7"),
    title: [Python Programming Fundamentals],
    subtitle: [Testing and Test-Driven Development],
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


= Today: Can We Trust Our Code?

- A program runs without crashing. Does that mean it is correct?
- We have built classes, menus, rules and persistent storage.
- Today we learn how to gather evidence that our code behaves as intended.
- Testing is part of development, not just something we do at the end.

= What Should happen?

```python
account = BankAccount("A001", "Alice", 100)
account.withdraw(150)
```
What should happen?
- A: Balance becomes negative.
- B: Withdrawal is rejected and balance stays at 100.
- C: Account is deleted.

*The specification tells us what correct means.*

= What Is Software Testing?
Testing is the process of checking software behaviour against expected behaviour.
#align(center)[
  #image("assets/testing-process.png", width: 100%, height:50%
  )
]
- A test passes when its checks succeed.
- A failed test provides evidence of a problem with the code, test or assumptions.
- Passing tests do not prove that there are no bugs.

= Why Do We Test?

- Find defects before users encounter them.
- Check requirements and business rules.
- Build confidence when refactoring or adding features.
- Prevent old bugs from returning (regression testing).
- Document what we expect our code to do.

*Would you trust an AI-generated change to your bank without testing it?*

= Where Testing Fits
#align(center)[
  #image("assets/testingfits.png", width: 100%, height:50%
  )
]

- Decide expected behaviour before writing a test.
- Run tests throughout development, not just before release.
- When a defect is found, investigate, fix and retest.
- Keep useful tests so that future changes can be checked again.

= Testing and Debugging Are Different

#grid(columns: (1fr, 1fr), gutter: 15pt,
  block(fill: rgb("#eaf2ff"), inset: 12pt)[*Testing*

Does the code behave as expected?

Example: withdrawal test fails.],
  block(fill: rgb("#e6f7ef"), inset: 12pt)[*Debugging*

Why does the code behave incorrectly?

Example: inspect the balance and withdrawal condition.],
)
Use the debugger we covered earlier to investigate a failing test.

= Different Levels of Testing

#table(columns: (1fr, 2fr), inset: 7pt,
  [*Level*], [*Example*],
  [Unit], [Test one BankAccount method in isolation.],
  [Integration], [Check Bank and JSON storage work together.],
  [System], [Run the complete menu-driven application.],
  [Acceptance], [Check the system meets the user's requirements.],
)
Today our main focus is automated unit testing.

= Manual and Automated Testing

- Manual: enter values in the menu and inspect the output.
- Automated: write code that executes and checks another piece of code.
- Manual testing is useful for exploring usability and unexpected interactions.
- Automated tests are repeatable and fast to rerun.
- Both approaches are useful; neither replaces the other.

= Design a Test Before Coding

#table(columns: (1.3fr, 1fr, 1.5fr), inset: 6pt,
 [*Scenario*], [*Input*], [*Expected*],
 [Normal withdrawal], [40 from 100], [Balance 60],
 [Boundary], [100 from 100], [Balance 0],
 [Too much], [101 from 100], [ValueError],
 [Invalid amount], [0 or -1], [ValueError],
)
For rejected withdrawals, also check that the balance remains unchanged.


= Test-Driven Development (TDD)

Write a test before implementing the behaviour.
- *Red:* write a test that fails for the expected reason.
- *Green:* write enough code to make it pass.
- *Refactor:* improve the code while keeping the tests passing.

TDD encourages small steps; it does not guarantee complete coverage.

= Red, Green, Refactor: BankAccount

```python
def test_deposit():
    account = BankAccount("A001", "Alice", 100)
    account.deposit(50)
    assert account.balance == 150
```
- Red: a placeholder deposit method leaves the balance at 100.
- Green: implement the deposit operation and rerun.
- Refactor: improve the implementation without changing behaviour.

= What Makes a Good Test?

- Fast, isolated and repeatable.
- Clear name and expected result.
- Self-checking: use assertions rather than visual inspection.
- Arrange, Act, Assert: prepare, execute, check.

= Questions?

#align(center + horizon)[#text(size: 1.6em, weight: "bold")[Thanks for watching — any questions?]]
