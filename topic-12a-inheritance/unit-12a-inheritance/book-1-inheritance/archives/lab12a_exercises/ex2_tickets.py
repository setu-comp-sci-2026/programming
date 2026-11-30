class Ticket:
    def __init__(self, event: str, base_price: float):
        if base_price <= 0:
            raise ValueError("Price must be positive")
        self._event = event
        self._base_price = base_price

    def get_price(self) -> float:
        return self._base_price

    def describe(self) -> str:
        return f"{self._event}: €{self.get_price():.2f}"


class StudentTicket(Ticket):
    def get_price(self) -> float:
        return super().get_price() * 0.8        # 20% off


class VIPTicket(Ticket):
    def __init__(self, event: str, base_price: float, perks: list):
        super().__init__(event, base_price)
        self._perks = perks

    def get_price(self) -> float:
        return super().get_price() + 50

    def describe(self) -> str:
        return f"{super().describe()} (VIP: {', '.join(self._perks)})"


tickets = [
    Ticket("Concert", 40),
    StudentTicket("Concert", 40),
    VIPTicket("Concert", 40, ["backstage", "free drink"]),
]
for t in tickets:
    print(t.describe())
total = sum(t.get_price() for t in tickets)
print(f"Total: €{total:.2f}")
