from bank_account import BankAccount
from savings_account import SavingsAccount
from current_account import CurrentAccount
from fixed_term_account import FixedTermAccount

f = FixedTermAccount("F001", "Carol", 5000, 0.04, 12)

print(isinstance(f, FixedTermAccount))
print(isinstance(f, SavingsAccount))
print(isinstance(f, BankAccount))
print(isinstance(f, CurrentAccount))

print(issubclass(FixedTermAccount, BankAccount))
print(issubclass(BankAccount, FixedTermAccount))

def account_type(acc):
    if isinstance(acc, SavingsAccount):
        return "Savings"
    elif isinstance(acc, FixedTermAccount):
        return "Fixed term"
    elif isinstance(acc, CurrentAccount):
        return "Current"
    return "Basic"

print(account_type(f))

class Bank:
    def __init__(self, name: str):
        self._name = name
        self._accounts = []          # has-a list of BankAccounts

    def add(self, account: BankAccount) -> None:
        self._accounts.append(account)

    def find(self, account_no: str):
        for acc in self._accounts:
            if acc.get_account_no() == account_no:
                return acc
        return None

    def total_deposits(self) -> float:
        return sum(acc.get_balance() for acc in self._accounts)

    def display(self) -> None:
        print(f"--- {self._name} ---")
        for acc in self._accounts:
            print(acc)


bank = Bank("SETU Credit Union")
bank.add(SavingsAccount("S001", "Alice", 1000, 0.03))
bank.add(CurrentAccount("C001", "Bob", -200))
bank.add(f)

bank.display()
print(bank.find("C001").get_owner())             # Bob
print(f"Total: €{bank.total_deposits():.2f}")    # Total: €5800.00
print(bank.find("X999"))                         # None
