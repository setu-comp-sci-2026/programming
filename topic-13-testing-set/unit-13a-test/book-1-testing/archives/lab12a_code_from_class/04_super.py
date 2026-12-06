from savings_account import SavingsAccount
from current_account import CurrentAccount

s = SavingsAccount("S001", "Alice", 1000, 0.03)
c = CurrentAccount("C001", "Bob", 100)

print(s.describe())   # S001 (Alice): €1000.00, Interest: 3.0%
print(c.describe())   # C001 (Bob): €100.00

class LabelledSavings(SavingsAccount):
    def __str__(self):
        return super().__str__() + " [Savings]"      # EXTENDS the parent

class ShortSavings(SavingsAccount):
    def __str__(self):
        return f"SavingsAccount: {self.get_owner()}"   # REPLACES the parent

print(LabelledSavings("S003", "Dara", 75))
print(ShortSavings("S004", "Eve", 75))
