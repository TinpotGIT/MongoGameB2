class Item:
    name: str
    description: str
    drop_rate: int
    rarity: str
    item_type: str
    stats: dict[str, int]

    def __init__(self, name, description, drop_rate, rarity, item_type, stats):
        self.name = name
        self.description = description
        self.drop_rate = drop_rate
        self.rarity = rarity
        self.item_type = item_type
        self.stats = stats

    def __str__(self):
        return (f"{self.name}")