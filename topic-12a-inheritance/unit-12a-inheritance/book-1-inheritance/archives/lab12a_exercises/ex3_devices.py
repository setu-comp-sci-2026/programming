class Device:
    def __init__(self, brand: str):
        self._brand = brand

    def power_on(self) -> str:
        return f"{self._brand} device starting"


class Phone(Device):
    def __init__(self, brand: str, number: str):
        super().__init__(brand)
        self._number = number

    def call(self, other: str) -> str:
        return f"{self._number} calling {other}"


class Smartphone(Phone):
    def __init__(self, brand: str, number: str):
        super().__init__(brand, number)
        self._apps = []

    def install(self, app: str) -> None:
        self._apps.append(app)

    def power_on(self) -> str:
        return f"{super().power_on()}, loading {len(self._apps)} apps"


s = Smartphone("Nova", "087-1234567")
s.install("Maps")
s.install("Music")
print(s.power_on())   # Nova device starting, loading 2 apps
print(s.call("999"))  # 087-1234567 calling 999
print([c.__name__ for c in Smartphone.__mro__])
