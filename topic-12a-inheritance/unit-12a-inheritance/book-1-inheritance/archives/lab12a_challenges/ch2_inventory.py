class Item:
    def __init__(self, name: str, weight: float):
        self._name = name
        self._weight = weight

    def get_name(self) -> str:
        return self._name

    def get_weight(self) -> float:
        return self._weight

    def __str__(self) -> str:
        return f"{self._name} ({self._weight} kg)"


class Weapon(Item):
    def __init__(self, name: str, weight: float, damage: int):
        super().__init__(name, weight)
        self._damage = damage

    def get_damage(self) -> int:
        return self._damage

    def __str__(self) -> str:
        return f"{super().__str__()} dmg {self._damage}"


class Potion(Item):
    def __init__(self, name: str, weight: float, heal: int):
        super().__init__(name, weight)
        self._heal = heal

    def get_heal(self) -> int:
        return self._heal

    def __str__(self) -> str:
        return f"{super().__str__()} +{self._heal} HP"


class Inventory:
    def __init__(self, max_weight: float):
        self._max_weight = max_weight
        self._items = []

    def total_weight(self) -> float:
        return sum(i.get_weight() for i in self._items)

    def add(self, item: Item) -> None:
        if self.total_weight() + item.get_weight() > self._max_weight:
            raise ValueError(f"Too heavy: cannot carry {item.get_name()}")
        self._items.append(item)

    def use(self, name: str) -> str:
        for item in self._items:
            if item.get_name() == name:
                if isinstance(item, Potion):
                    self._items.remove(item)
                    return f"You drink the {name} and heal {item.get_heal()} HP"
                elif isinstance(item, Weapon):
                    return f"You swing the {name} for {item.get_damage()} damage"
                return f"You can't use the {name}"
        raise ValueError(f"No {name} in inventory")

    def display(self) -> None:
        for item in sorted(self._items, key=lambda i: i.get_weight(), reverse=True):
            print(" ", item)
        print(f"  Total: {self.total_weight()}/{self._max_weight} kg")


bag = Inventory(10)
bag.add(Weapon("Sword", 4.5, 12))
bag.add(Potion("Red Potion", 0.5, 25))
bag.add(Item("Rope", 2.0))
bag.display()
print(bag.use("Red Potion"))
print(bag.use("Sword"))
print(bag.use("Rope"))
try:
    bag.add(Weapon("Hammer", 6.0, 20))
except ValueError as e:
    print(f"Error: {e}")
