from fixed_term_account import FixedTermAccount

f = FixedTermAccount("F001", "Carol", 5000, 0.04, 12)
print(f)

f.deposit(1000)          # from BankAccount
f.add_interest()         # from SavingsAccount
print(f.get_balance())

try:
    f.withdraw(100)      # FixedTermAccount's own
except ValueError as e:
    print(f"Error: {e}")

for cls in FixedTermAccount.__mro__:
    print(cls.__name__)

class A:
    def hello(self): return "A"
    def bye(self): return "A bye"

class B(A):
    def hello(self): return "B"

class C(B):
    pass

c = C()
print(c.hello(), c.bye())
