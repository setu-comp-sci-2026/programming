from bank_account import BankAccount

class CurrentAccount(BankAccount):
    def __init__(self, account_no: str, owner: str,
                 balance: float = 0, overdraft_limit: float = 500):
        super().__init__(account_no, owner, balance)
        if overdraft_limit < 0:
            raise ValueError("Overdraft limit cannot be negative")
        self._overdraft_limit = overdraft_limit

    def get_overdraft_limit(self) -> float:
        return self._overdraft_limit

    def withdraw(self, amount: float) -> None:      # overrides BankAccount.withdraw
        if amount <= 0:
            raise ValueError("Withdrawal must be positive")
        if amount > self._balance + self._overdraft_limit:
            raise ValueError("Overdraft limit exceeded")
        self._balance -= amount                     # may go below 0

    def __str__(self) -> str:
        return (f"CurrentAccount {self._account_no} ({self._owner}): "
                f"€{self._balance:.2f} (overdraft €{self._overdraft_limit:.0f})")
