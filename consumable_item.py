from item import Item
from entity import Entity

class Consumable(Item):

    def __init__(self, name, description, drop_rate, rarity, item_type, stats):
        self.name = name
        self.description = description
        self.drop_rate = drop_rate
        self.rarity = rarity
        self.item_type = item_type
        self.stats = stats

    #use(target: Entity):
    #   pour chaque stats dans le dict de stats
    #       ajoute la stat à celle de l'entité

    def use(self, target: Entity):
        target.hp += self.stats["hp"]
        target.max_hp += self.stats["hp"]
        target.attack += self.stats["attack"]
        target.defense += self.stats["defense"]