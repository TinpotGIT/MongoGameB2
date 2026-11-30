from entity import Entity
from equipable_item import Equipable
from item import Item
from enemy import Enemy

from affichage import Affichage
from vue import *

class Character(Entity):

    def __init__(self, name, hp, max_hp, attack, defense, equipement=None):
        self.name = name
        self.hp = hp
        self.max_hp = max_hp
        self.attack = attack
        self.defense = defense
        self.equipment = equipement if equipement is not None else []
    
    @property
    def attack(self):
        return self._attack

    @property
    def defense(self):
        return self._defense

    @attack.setter
    def attack(self, value):
        self._attack = value

    @defense.setter
    def defense(self, value):
        self._defense = value

    #equip_item(Item)
    #ajouter l'objet Item dans la liste d'equipement
    def equip_item(self, item: Equipable, inventory: list[Item]):
        if not self.is_slot_available(self, item.item_type):
            removed_item = self.get_equipment(self, item.item_type)
            self.unequip_item(self, removed_item, inventory)
        self.equipment.append(item)

    #unequip_item(Item)
    #enlève l'objet Item dans la liste d'equipement
    def unequip_item(self, item: Equipable, inventory: list[Item]):
        self.equipment.remove(item)
        inventory.append(item)

    #is_slot_available(slot_name):
    # cherche dans tous les equipable de la liste d'equipement:
    #   est-ce que cet equipable est d'item_type slot_name:
    #       si oui retourne fau
    #   sinon retourne vrai
    def is_slot_available(self, slot_name: str):
        for item in self.equipment:
            if item.item_type == slot_name:
                return False
        return True

    #get_equipment(slot_name):
    # cherche dans tous les equipable de la liste d'equipement:
    #   est-ce que cet equipable est d'item_type slot_name:
    #       retourne cet equipable
    # retourne equipable vide
    def get_equipment(self, slot_name: str):
        for item in self.equipment:
            if item.item_type == slot_name:
                return item
        return None
    
    #project_damage(target: Entity):
    #   si target.defense < attack
    #       retourne attack - target.defense
    #   retourne 0

    def project_damage(self, target: Entity):
        if target.defense < self.attack:
            return (self.attack - target.defense)
        return 0

    def play_turn(self, monsters: list[Enemy], affichage: Affichage):
        index = affichage.display_vue(vue_tour_joueur(player.team, self, monsters))
        match index:
            case 0:
                monster = affichage.display_vue(vue_choix_cible(player.team, self, monsters))
                self.attack_entity(monster)
            case 1:
                pass
            case 2:
                pass