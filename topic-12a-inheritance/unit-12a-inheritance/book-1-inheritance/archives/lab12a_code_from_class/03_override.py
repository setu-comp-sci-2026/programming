from savings_account import SavingsAccount
from current_account import CurrentAccount

accounts = [
    SavingsAccount("S001", "Alice", 1000, 0.03),
    CurrentAccount("C001", "Bob", 100),
    SavingsAccount("S002", "Carol", 40),
]

for acc in accounts:
    print(acc)

for acc in accounts:
    try:
        acc.withdraw(200)
        print(f"{acc.get_owner()}: OK, balance €{acc.get_balance():.2f}")
    except ValueError as e:
        print(f"{acc.get_owner()}: {e}")
