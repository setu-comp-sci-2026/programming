from bank_account import BankAccount

class SavingsAccount(BankAccount):
    pass

acc = SavingsAccount("S001", "Alice", 100)
acc.deposit(50)
print(acc.get_owner())     # Alice
print(acc.get_balance())   # 150
print(acc)                 # BankAccount S001 (Alice): €150.00
print(type(acc).__name__)  # SavingsAccount
try:
    acc.withdraw(500)
except ValueError as e:
    print(f"Error: {e}")
