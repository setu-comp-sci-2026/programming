class Song:
    def __init__(self, title: str, artist: str, seconds: int):
        if seconds <= 0:
            raise ValueError("Length must be positive")
        self._title = title
        self._artist = artist
        self._seconds = seconds

    def get_seconds(self) -> int:
        return self._seconds

    def __str__(self) -> str:
        m, s = divmod(self._seconds, 60)
        return f"{self._title} - {self._artist} ({m}:{s:02d})"


class Playlist:
    def __init__(self, name: str):
        self._name = name
        self._songs = []                 # has-a list of Songs

    def add(self, song: Song) -> None:
        self._songs.append(song)

    def total_seconds(self) -> int:
        return sum(song.get_seconds() for song in self._songs)

    def __str__(self) -> str:
        m, s = divmod(self.total_seconds(), 60)
        lines = [f"{self._name} ({len(self._songs)} songs, {m}:{s:02d})"]
        for i, song in enumerate(self._songs, start=1):
            lines.append(f"  {i}. {song}")
        return "\n".join(lines)


p = Playlist("Study Mix")
p.add(Song("Rain Loop", "Lo Fi Kid", 185))
p.add(Song("Night Bus", "Echo Park", 242))
p.add(Song("Focus", "The Quiet", 200))
print(p)
