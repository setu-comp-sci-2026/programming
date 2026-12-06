class BankAccount:
    def __init__(self, account_no: str, owner: str, balance: float = 0):
        self._account_no = account_no
        self._owner = owner
        self._balance = balance

    def get_account_no(self) -> str:
        return self._account_no

    def get_owner(self) -> str:
        return self._owner

    def get_balance(self) -> float:
        return self._balance

    def deposit(self, amount: float) -> None:
        if amount <= 0:
            raise ValueError("Deposit must be positive")
        self._balance += amount

    def withdraw(self, amount: float) -> None:
        if amount <= 0:
            raise ValueError("Withdrawal must be positive")
        if amount > self._balance:
            raise ValueError("Insufficient funds")
        self._balance -= amount

    def __str__(self) -> str:
        return f"BankAccount {self._account_no} ({self._owner}): €{self._balance:.2f}"

    def describe(self) -> str:
        return f"{self._account_no} ({self._owner}): €{self._balance:.2f}"
