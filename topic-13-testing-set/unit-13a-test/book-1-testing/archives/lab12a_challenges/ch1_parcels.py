class Parcel:
    def __init__(self, tracking_id: str, weight_kg: float):
        if weight_kg <= 0:
            raise ValueError("Weight must be positive")
        self._tracking_id = tracking_id
        self._weight_kg = weight_kg

    def get_tracking_id(self) -> str:
        return self._tracking_id

    def cost(self) -> float:
        return 5.00 + 1.50 * self._weight_kg

    def __str__(self) -> str:
        return f"{self._tracking_id}: {self._weight_kg} kg, €{self.cost():.2f}"


class ExpressParcel(Parcel):
    def cost(self) -> float:
        return super().cost() * 1.5

    def __str__(self) -> str:
        return super().__str__() + " [EXPRESS]"


class InternationalParcel(Parcel):
    def __init__(self, tracking_id: str, weight_kg: float, country: str):
        super().__init__(tracking_id, weight_kg)
        self._country = country

    def cost(self) -> float:
        return super().cost() + 12.00

    def __str__(self) -> str:
        return super().__str__() + f" → {self._country}"


class Depot:
    def __init__(self):
        self._parcels = []

    def add(self, parcel: Parcel) -> None:
        if self.find(parcel.get_tracking_id()) is not None:
            raise ValueError(f"Duplicate tracking id: {parcel.get_tracking_id()}")
        self._parcels.append(parcel)

    def find(self, tracking_id: str):
        for p in self._parcels:
            if p.get_tracking_id() == tracking_id:
                return p
        return None

    def total_revenue(self) -> float:
        return sum(p.cost() for p in self._parcels)

    def display(self) -> None:
        for p in sorted(self._parcels, key=lambda p: p.cost(), reverse=True):
            print(p)


d = Depot()
d.add(Parcel("P001", 2))
d.add(ExpressParcel("P002", 2))
d.add(InternationalParcel("P003", 1, "France"))
d.display()
print(f"Revenue: €{d.total_revenue():.2f}")
try:
    d.add(Parcel("P001", 5))
except ValueError as e:
    print(f"Error: {e}")
