from bank_account import BankAccount

class BrokenSavings(BankAccount):
    def __init__(self, account_no, owner, balance=0, interest_rate=0.02):
        self._interest_rate = interest_rate      # forgot super().__init__!

b = BrokenSavings("S009", "Zed", 100)

try:
    print(b.get_owner())
except AttributeError as e:
    print(f"AttributeError: {e}")
