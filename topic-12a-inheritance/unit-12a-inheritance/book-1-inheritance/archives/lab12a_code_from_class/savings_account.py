from bank_account import BankAccount

class SavingsAccount(BankAccount):
    def __init__(self, account_no: str, owner: str,
                 balance: float = 0, interest_rate: float = 0.02):
        super().__init__(account_no, owner, balance)   # parent sets up the 3 shared attributes
        self._interest_rate = interest_rate            # child adds the new one

    def get_interest_rate(self) -> float:
        return self._interest_rate

    def add_interest(self) -> None:
        self.deposit(self._balance * self._interest_rate)

    def __str__(self) -> str:
        return (f"SavingsAccount {self._account_no} ({self._owner}): "
                f"€{self._balance:.2f} @ {self._interest_rate:.1%}")

    def describe(self) -> str:
        base = super().describe()          # the parent's text
        return f"{base}, Interest: {self._interest_rate:.1%}"
