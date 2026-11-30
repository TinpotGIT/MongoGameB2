class Entity:
    name: str
    hp: int
    max_hp: int
    attack: int
    defense: int

    def __init__(self, name, hp, max_hp, attack, defense):
        self.name = name
        self.hp = hp
        self.max_hp = max_hp
        self.attack = attack
        self.defense = defense

    def __str__(self):
        return(f"Name : {self.name}\nHp : {self.hp}/{self.max_hp}\nAttack : {self.attack}\nDefense : {self.defense}")
    
    #is alive(self):
    #   si self.pv <= 0:
    #       retourne faux
    #   retourne vrai

    def is_alive(self):
        if self.hp <= 0:
            return False
        return True

    #take_damage(self, amount):
    #si la vie apres degat est inferieur a 0:
    #   met la vie a 0
    #sinon
    #   retire amount a self.hp

    def take_damage(self, amount: int):
        if self.hp - amount < 0:
            self.hp = 0
        else:
            self.hp -= amount

    #heal(self, amount):
    #si self.hp + amount <= maxHp:
    #   ajoute amount a self.hp
    #sinon
    #   self.hp = maxHp

    def heal(self, amount):
        if self.hp + amount < self.max_hp:
            self.hp += amount
        else:
            self.hp = self.max_hp

    #attack(self, entity)
    #appel take_damage de l'entity pour les degats

    def attack_entity(self, enemy):
        enemy.take_damage(self.attack)

    def play_turn():
        pass