from bank_account import BankAccount

def test_initial_balance():
    account = BankAccount("12345678", "Alice", 100.0)
    assert account.get_balance() == 100.0

def test_deposit():
    account = BankAccount("12345678","Alice", 100.0)
    account.deposit(50.0)
    assert account.get_balance() == 150.0

def test_withdraw():
    account = BankAccount("12345678","Alice", 100.0)
    account.withdraw(30.0)
    assert account.get_balance() == 70.0

