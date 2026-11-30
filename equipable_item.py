from item import Item

class Equipable(Item):

    def __init__(self, name, description, drop_rate, rarity, item_type, stats):
        self.name = name
        self.description = description
        self.drop_rate = drop_rate
        self.rarity = rarity
        self.item_type = item_type
        self.stats = stats