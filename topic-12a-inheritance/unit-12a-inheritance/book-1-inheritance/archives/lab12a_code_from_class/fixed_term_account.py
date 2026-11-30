from savings_account import SavingsAccount

class FixedTermAccount(SavingsAccount):
    def __init__(self, account_no: str, owner: str, balance: float,
                 interest_rate: float, term_months: int):
        super().__init__(account_no, owner, balance, interest_rate)   # → SavingsAccount
        self._term_months = term_months

    def get_term_months(self) -> int:
        return self._term_months

    def withdraw(self, amount: float) -> None:       # overrides
        raise ValueError("No withdrawals until the term ends")

    def __str__(self) -> str:
        return f"{super().__str__()} [fixed {self._term_months} months]"
