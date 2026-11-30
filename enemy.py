from item import Item
from entity import Entity

from random import random

class Enemy(Entity):

    dropables: list[Item]

    def __init__(self, name, hp, max_hp, attack, defense, dropables = None):
        self.name = name
        self.hp = hp
        self.max_hp = max_hp
        self.attack = attack
        self.defense = defense
        self.dropables = dropables if dropables is not None else []

    #drop_loot():
    #   crée une liste vide d'item
    #   pour chaque objet dans la liste de drops:
    #       si roll_chance(rarity):
    #           ajoute objet à la liste
    #   retourne liste
    def drop_loot(self):
        loot_list: list[Item] = []
        for drop in self.dropables:
            if random <= drop.drop_rate:
                loot_list.append(drop)
        return loot_list

    #play_turn(player: Entity):
    #   si l'enemy est en vie:
    #       attack le personnage  
    def play_turn(self, character: Entity):
        if self.is_alive:
            self.attack_entity(character)