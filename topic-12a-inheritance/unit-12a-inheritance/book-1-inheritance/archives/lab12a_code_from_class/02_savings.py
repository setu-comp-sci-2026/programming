from savings_account import SavingsAccount

s = SavingsAccount("S001", "Alice", 1000, 0.03)
s.add_interest()
print(s)                        # SavingsAccount S001 (Alice): €1030.00 @ 3.0%

s2 = SavingsAccount("S002", "Bob", 500)
print(s2.get_interest_rate())   # 0.02  (the default)
