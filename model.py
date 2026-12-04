"""Couche d'accès aux données MongoDB (DTO + requêtes).

Les classes de ce fichier représentent les documents stockés en base.
Les classes de jeu (game_classes.py) sont construites à partir de ces DTO.
"""
from dataclasses import dataclass
from typing import Dict, List, Any, Optional, TYPE_CHECKING
import sqlite3

if TYPE_CHECKING:
    from game_classes import Enemy, Equipable, Consumable


@dataclass
class CharacterDB:
    name: str
    hp: int
    defense: int
    attack: int

    def __dict__(self):
        return {
            "name": self.name,
            "hp": self.hp,
            "defense": self.defense,
            "attack": self.attack
        }

    @classmethod
    def from_tuple(cls, data: tuple) -> "CharacterDB":
        return cls(
            name=data[0],
            hp=data[1],
            defense=data[2],
            attack=data[3]
        )
    
    @classmethod
    def find_by_name(cls, db : sqlite3.Cursor, name: str) -> Optional["CharacterDB"]:
        db.execute(f"SELECT * FROM Character where name = ?", (name,))
        result = db.fetchone()
        return cls.from_tuple(result) if result else None

    @classmethod
    def find_all(cls, db : sqlite3.Cursor) -> List["CharacterDB"]:
        db.execute(f"SELECT * FROM Character")
        table = db.fetchall()
        return [cls.from_tuple(result) for result in table]


@dataclass
class MonsterDB:
    name: str
    hp: int
    defense: int
    attack: int
    dropable: List["Item"]

    def __dict__(self):
        return {
            "name": self.name,
            "hp": self.hp,
            "defense": self.defense,
            "attack": self.attack,
            "dropable": [item.name for item in self.dropable]
        }

    @classmethod
    def from_tuple(cls, db, data: tuple) -> "MonsterDB":
        db.execute(f"SELECT item_name FROM MonsterDrops where monster_name = ?", (data[0],))
        items = db.fetchall()
        print(items)
        return cls(
            name=data[0],
            hp=data[1],
            defense=data[2],
            attack=data[3],
            dropable=[Item.get_from_name(db, item_name[0])
                      for item_name in items]
        )

    @classmethod
    def find_all(cls, db : sqlite3.Cursor) -> List["MonsterDB"]:
        db.execute(f"SELECT * FROM Monster")
        table = db.fetchall()
        return [cls.from_tuple(db, result) for result in table]
    
    @classmethod
    def find_by_name(cls, db : sqlite3.Cursor, name: str) -> Optional["MonsterDB"]:
        db.execute(f"SELECT * FROM Monster where name = ?", (name,))
        result = db.fetchone()
        return cls.from_tuple(db, result) if result else None

    def to_enemy(self, db: sqlite3.Cursor, difficulty: "Difficulty") -> "Enemy":
        """Construit un ennemi de jeu avec les multiplicateurs du lap appliqués."""
        from game_classes import Enemy

        hp = int(self.hp * difficulty.health_multiplier)
        return Enemy(
            name=self.name,
            hp=hp,
            max_hp=hp,
            attack=int(self.attack * difficulty.attack_multiplier),
            defense=int(self.defense * difficulty.defense_multiplier),
            dropables=[item.to_game_item(db, difficulty.item_multiplier)
                       for item in self.dropable]
        )


@dataclass
class ScoreDB:
    player_name: str
    score: int

    def __dict__(self):
        return {
            "player_name": self.player_name,
            "score": self.score
        }

    @classmethod
    def from_tuple(cls, data: tuple[int, int, str]) -> "ScoreDB":
        return cls(player_name=data[2], score=data[1])

    @classmethod
    def get_leaderboard(cls, db : sqlite3.Cursor, limit: int = 10) -> List["ScoreDB"]:
        db.execute(f"SELECT * FROM Score ORDER BY value")
        results = db.fetchmany(limit)
        return [cls.from_tuple(result) for result in results]

    def save(self, db : sqlite3.Cursor) -> None:
        db.execute(f"INSERT INTO Score (value, player_name) VALUES (?, ?)", (self.score, self.player_name))


@dataclass
class CharacterSaveDB:
    name: str
    hp: int
    equipement: List["Item"]

    def __dict__(self):
        return {
            "name": self.name,
            "hp": self.hp,
            "equipement": [item.name for item in self.equipement]
        }

    @classmethod
    def from_tuple(cls, db : sqlite3.Cursor, data: Dict[str, Any]) -> "CharacterSaveDB":
        db.execute(f"SELECT item_name FROM CharacterEquipment where id_charactersave = ?", (data[3],))
        items = db.fetchall()
        return cls(
            name=data[1],
            hp=data[2],
            equipement=[Item.get_from_name(db, item_name[0])
                        for item_name in items]
        )


@dataclass
class MonsterSaveDB:
    name: str
    hp: int

    def __dict__(self):
        return {
            "name": self.name,
            "hp": self.hp
        }

    @classmethod
    def from_tuple(cls, db : sqlite3.Cursor, data: tuple) -> "MonsterSaveDB":
        return cls(name=data[1], hp=data[2])


@dataclass
class SaveDB:
    player_name: str
    score: int
    equipe: List[CharacterSaveDB]
    monsters: List[MonsterSaveDB]
    inventaire: List["Item"]
    vague_actuelle: int = 1

    def __dict__(self):
        return {
            "player_name": self.player_name,
            "score": self.score,
            "vague_actuelle": self.vague_actuelle,
            "equipe": [char.__dict__() for char in self.equipe],
            "monsters": [mon.__dict__() for mon in self.monsters],
            "inventaire": [item.name for item in self.inventaire]
        }

    @classmethod
    def from_tuple(cls, db : sqlite3.Cursor, data: tuple) -> "SaveDB":
        db.execute(f"SELECT * FROM CharacterSave where id_save = ?", (data[0],))
        savedChars = db.fetchall()
        equipe=[CharacterSaveDB.from_tuple(db, char) for char in savedChars]
        db.execute(f"SELECT * FROM MonsterSave where id_save = ?", (data[0],))
        savedMonsters = db.fetchall()
        monsters=[MonsterSaveDB.from_tuple(db, mon) for mon in savedMonsters]
        db.execute(f"SELECT item_name FROM Inventory where id_save = ?", (data[0],))
        savedInventory = db.fetchall()
        inventaire=[Item.get_from_name(db, item_name[0]) for item_name in savedInventory]
        return cls(
            player_name=data[1],
            score=data[2],
            vague_actuelle=data[3],
            equipe=equipe,
            monsters=monsters,
            inventaire=inventaire
        )

    @classmethod
    def find_all(cls, db : sqlite3.Cursor) -> List["SaveDB"]:
        db.execute(f"SELECT * FROM Save")
        results = db.fetchall()
        return [cls.from_tuple(db, result) for result in results]

    @classmethod
    def find_by_player(cls, db : sqlite3.Cursor, player_name: str) -> Optional["SaveDB"]:
        db.execute(f"SELECT * FROM Save WHERE player_name = ?", (player_name,))
        result = db.fetchone()
        return cls.from_tuple(db, result) if result else None

    def save(self, db : sqlite3.Cursor) -> None:
        # Une seule sauvegarde par joueur : on écrase l'ancienne
        # je veux recuperer le plus grand id dans la db save
        db.execute(f"SELECT MAX(id) FROM Save WHERE player_name = ?", (self.player_name,))
        max_id = db.fetchone()[0]
        id = max_id + 1 if max_id is not None else 1
        db.execute(f"INSERT OR REPLACE INTO Save (id, player_name, score, current_wave) VALUES (?, ?, ?, ?)", (id, self.player_name, self.score, self.vague_actuelle))

    @classmethod
    def delete(cls, db : sqlite3.Cursor, player_name: str) -> None:
        db.execute(f"DELETE FROM Save WHERE player_name = ?", (player_name,))


@dataclass
class Item:
    name: str
    item_type: str
    rarity: str
    effect: Dict[str, int]
    consumable: bool

    def __dict__(self):
        return {
            "name": self.name,
            "item_type": self.item_type,
            "rarity": self.rarity,
            "effect": self.effect,
            "consumable": self.consumable
        }

    @classmethod
    def from_tuple(cls, data: tuple, db: sqlite3.Cursor) -> "Item":
        return cls(
            name=data[0],
            item_type=data[1],
            rarity=data[2],
            effect={row[0]: row[1] for row in db.execute(f"SELECT type, value FROM Effect WHERE item_name = ?", (data[0],)).fetchall()},
            consumable=data[3] == 1
        )

    @classmethod
    def get_drop_rate(cls, db : sqlite3.Cursor, rarity: str) -> float:
        db.execute(f"SELECT drop_rate FROM Rarity where name = ?", (rarity,))
        rarity_record = db.fetchone()
        if rarity_record is None:
            raise ValueError(f"Rareté inconnue : {rarity}")
        return rarity_record[0]

    @classmethod
    def get_from_name(cls, db : sqlite3.Cursor, name: str) -> "Item":
        db.execute(f"SELECT * FROM Item WHERE name = ?", (name,))
        item_data = db.fetchone()
        if item_data is None:
            raise ValueError(f"Item inconnu : {name}")
        return cls.from_tuple(item_data, db)

    def to_game_item(self, db : sqlite3.Cursor, item_multiplier: float = 1.0) -> "Equipable | Consumable":
        from game_classes import Consumable, Equipable

        item_class = Consumable if self.consumable else Equipable
        drop_rate = min(1.0, Item.get_drop_rate(
            db, self.rarity) * item_multiplier)
        return item_class(
            name=self.name,
            item_type=self.item_type,
            stats=dict(self.effect),
            drop_rate=drop_rate,
            rarity=self.rarity
        )


@dataclass
class VagueDB:
    start_number: int
    end_number: int
    monsters: List[MonsterDB]

    def __dict__(self):
        return {
            "start_number": self.start_number,
            "end_number": self.end_number,
            "monsters": [mon.__dict__() for mon in self.monsters]
        }

    @classmethod
    def find_wave_number(cls, db: sqlite3.Cursor, vague_actuelle: int) -> int:
        """Ramène le numéro de vague dans [1, max_wave] (les vagues bouclent à chaque lap)."""
        max_wave = cls._get_max_wave(db)
        return (vague_actuelle - 1) % max_wave + 1

    @classmethod
    def get_lap(cls, db: sqlite3.Cursor, vague_actuelle: int) -> int:
        return (vague_actuelle - 1) // cls._get_max_wave(db) + 1

    @classmethod
    def get_wave(cls, db: sqlite3.Cursor, vague_bornee: int):
        wave = db.execute(f"SELECT * FROM Wave WHERE start_number <= ? AND end_number >= ?", (vague_bornee, vague_bornee)).fetchone()
        if wave is None:
            raise ValueError(f"Aucune vague trouvée pour le numéro {vague_bornee}")
        return wave

    @classmethod
    def get_enemies(cls, db: sqlite3.Cursor, vague_bornee: int, lap: int) -> List["Enemy"]:
        wave = cls.get_wave(db, vague_bornee)
        difficulty = Difficulty.get_difficulty(db, lap)
        wave_monster_names = db.execute(f"SELECT monster_name FROM WaveMonsters WHERE wave_id = ?", (wave[0],)).fetchall()
        possible_monsters = [MonsterDB.find_by_name(db, name[0]) for name in wave_monster_names]
        return [mon.to_enemy(db, difficulty) for mon in possible_monsters]

    @classmethod
    def _get_max_wave(cls, db: sqlite3.Cursor) -> int:
        max_wave_record = db.execute(f"SELECT * FROM Wave ORDER BY end_number DESC LIMIT 1").fetchone()
        if max_wave_record is None:
            raise ValueError(
                "Impossible de déterminer le nombre maximum de vagues")
        return max_wave_record[1]


@dataclass
class Difficulty:
    lap: int
    health_multiplier: float
    attack_multiplier: float
    defense_multiplier: float
    item_multiplier: float

    def __dict__(self):
        return {
            "lap": self.lap,
            "health_multiplier": self.health_multiplier,
            "attack_multiplier": self.attack_multiplier,
            "defense_multiplier": self.defense_multiplier,
            "item_multiplier": self.item_multiplier
        }

    @classmethod
    def from_tuple(cls, data:tuple) -> "Difficulty":
        return cls(
            lap=data[0],
            health_multiplier=data[1],
            attack_multiplier=data[2],
            defense_multiplier=data[3],
            item_multiplier=data[4]
        )

    @classmethod
    def get_difficulty(cls, db: sqlite3.Cursor, lap: int) -> "Difficulty":
        diff_record = db.execute(f"SELECT * FROM Difficulty WHERE lap = ?", (lap,)).fetchone()
        if diff_record is None:
            # Au-delà du dernier lap défini, on garde la difficulté maximale
            diff_record = db.execute(f"SELECT * FROM Difficulty ORDER BY lap DESC LIMIT 1").fetchone()
        if diff_record is None:
            raise ValueError(
                f"Impossible de trouver la difficulté pour le LAP {lap}")
        return cls.from_tuple(diff_record)


@dataclass
class Rarity:
    name: str
    drop_rate: float

    def __dict__(self):
        return {
            "name": self.name,
            "drop_rate": self.drop_rate
        }
