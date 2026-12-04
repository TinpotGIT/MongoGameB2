CREATE TABLE IF NOT EXISTS "Character" (
	"name" TEXT NOT NULL,
	"hp" INTEGER,
	"defense" INTEGER,
	"attack" INTEGER,
	PRIMARY KEY("name"),
	FOREIGN KEY ("name") REFERENCES "CharacterSave"("name")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "Difficulty" (
	"lap" INTEGER NOT NULL,
	"health_multiplier" NUMERIC,
	"defense_multiplier" NUMERIC,
	"attack_multiplier" NUMERIC,
	"item_multiplier" NUMERIC,
	PRIMARY KEY("lap")
);

CREATE TABLE IF NOT EXISTS "Item" (
	"name" TEXT NOT NULL,
	"item_type" TEXT,
	"rarity" TEXT,
	"consumable" BOOLEAN,
	PRIMARY KEY("name")
);

CREATE TABLE IF NOT EXISTS "Effect" (
	"id" INTEGER NOT NULL,
	"type" TEXT,
	"value" INTEGER,
	"item_name" TEXT,
	PRIMARY KEY("id"),
	FOREIGN KEY ("item_name") REFERENCES "Item"("name")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "Monster" (
	"name" TEXT NOT NULL,
	"hp" INTEGER,
	"defense" INTEGER,
	"attack" INTEGER,
	PRIMARY KEY("name")
);

CREATE TABLE IF NOT EXISTS "MonsterDrops" (
	"id" INTEGER NOT NULL,
	"monster_name" TEXT,
	"item_name" TEXT,
	PRIMARY KEY("id"),
	FOREIGN KEY ("monster_name") REFERENCES "Monster"("name")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY ("item_name") REFERENCES "Item"("name")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "Rarity" (
	"name" TEXT NOT NULL,
	"drop_rate" NUMERIC,
	PRIMARY KEY("name"),
	FOREIGN KEY ("name") REFERENCES "Item"("rarity")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "Wave" (
	"id" INTEGER NOT NULL,
	"start_number" INTEGER,
	"end_number" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id") REFERENCES "WaveMonsters"("wave_id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "WaveMonsters" (
	"id" INTEGER NOT NULL,
	"monster_name" TEXT,
	"wave_id" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("monster_name") REFERENCES "Monster"("name")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "Save" (
	"id" INTEGER NOT NULL,
	"player_name" TEXT,
	"score" INTEGER,
	"current_wave" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id") REFERENCES "MonsterSave"("id_save")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY ("id") REFERENCES "CharacterSave"("id_save")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "CharacterSave" (
	"id" INTEGER NOT NULL,
	"name" TEXT,
	"hp" INTEGER,
	"id_save" INTEGER,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "MonsterSave" (
	"id" INTEGER NOT NULL,
	"name" TEXT,
	"hp" INTEGER,
	"id_save" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("name") REFERENCES "Monster"("name")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "Score" (
	"id" INTEGER NOT NULL,
	"value" INTEGER,
	"player_name" TEXT,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "CharacterEquipment" (
	"id" INTEGER NOT NULL,
	"id_charactersave" INTEGER,
	"item_name" TEXT,
	PRIMARY KEY("id"),
	FOREIGN KEY ("item_name") REFERENCES "Item"("name")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY ("id_charactersave") REFERENCES "CharacterSave"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "Inventory" (
	"id" INTEGER NOT NULL,
	"id_save" INTEGER,
	"item_name" TEXT,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id_save") REFERENCES "Save"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY ("item_name") REFERENCES "Item"("name")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

-- Données de difficulté
INSERT OR IGNORE INTO "Difficulty" ("lap", "health_multiplier", "defense_multiplier", "attack_multiplier", "item_multiplier") VALUES
	(1, 1.0, 1.0, 1.0, 1.0),
	(2, 1.2, 1.15, 1.2, 1.1),
	(3, 1.5, 1.3, 1.5, 1.25),
	(4, 2.0, 1.6, 2.0, 1.5);

-- Objets
INSERT OR IGNORE INTO "Item" ("name", "item_type", "rarity", "consumable") VALUES
	('Potion', 'consumable', 'Common', 1),
	('Grande Potion', 'consumable', 'Rare', 1),
	('Casque de Fer', 'armor', 'Common', 0),
	('Bouclier de Bois', 'armor', 'Common', 0),
	('Bottes de Cuir', 'armor', 'Rare', 0),
	('Elixir de Mana', 'consumable', 'Rare', 1),
	('Armure du Dragon', 'armor', 'Legendary', 0),
	('Gantelets du Dragon', 'armor', 'Epic', 0);

INSERT OR IGNORE INTO "Rarity" ("name", "drop_rate") VALUES
	('Common', 0.60),
	('Rare', 0.30),
	('Epic', 0.08),
	('Legendary', 0.02);

-- Effets des objets (plusieurs effets possibles pour un même objet)
INSERT OR IGNORE INTO "Effect" ("id", "type", "value", "item_name") VALUES
	(1, 'heal', 50, 'Potion'),
	(2, 'speed', 5, 'Potion'),
	(3, 'heal', 120, 'Grande Potion'),
	(4, 'defense', 12, 'Grande Potion'),
	(5, 'defense', 8, 'Casque de Fer'),
	(6, 'health', 20, 'Casque de Fer'),
	(7, 'defense', 10, 'Bouclier de Bois'),
	(8, 'attack', 4, 'Bouclier de Bois'),
	(9, 'defense', 18, 'Bottes de Cuir'),
	(10, 'speed', 12, 'Bottes de Cuir'),
	(11, 'defense', 25, 'Armure du Dragon'),
	(12, 'health', 40, 'Armure du Dragon'),
	(13, 'mana', 80, 'Elixir de Mana'),
	(14, 'heal', 30, 'Elixir de Mana'),
	(15, 'defense', 35, 'Gantelets du Dragon'),
	(16, 'attack', 15, 'Gantelets du Dragon');

-- Monstres
INSERT OR IGNORE INTO "Monster" ("name", "hp", "defense", "attack") VALUES
	('Slime', 30, 5, 8),
	('Gobelin', 55, 10, 15),
	('Orc', 100, 18, 25),
	('Squelette', 70, 12, 20),
	('Dragon', 300, 40, 55),
	('Loup Noir', 45, 8, 18);

INSERT OR IGNORE INTO "MonsterDrops" ("id", "monster_name", "item_name") VALUES
	(1, 'Slime', 'Potion'),
	(2, 'Gobelin', 'Casque de Fer'),
	(3, 'Gobelin', 'Bouclier de Bois'),
	(4, 'Orc', 'Bottes de Cuir'),
	(5, 'Squelette', 'Grande Potion'),
	(6, 'Dragon', 'Gantelets du Dragon'),
	(7, 'Dragon', 'Armure du Dragon'),
	(8, 'Loup Noir', 'Elixir de Mana'),
	(9, 'Dragon', 'Bottes de Cuir');

-- Vagues : plusieurs monstres dans chaque vague
INSERT OR IGNORE INTO "WaveMonsters" ("id", "monster_name", "wave_id") VALUES
	(1, 'Slime', 1),
	(2, 'Loup Noir', 1),
	(3, 'Gobelin', 1),
	(4, 'Gobelin', 2),
	(5, 'Squelette', 2),
	(6, 'Loup Noir', 2),
	(7, 'Orc', 3),
	(8, 'Gobelin', 3),
	(9, 'Squelette', 3),
	(10, 'Dragon', 4),
	(11, 'Orc', 4),
	(12, 'Squelette', 4);

INSERT OR IGNORE INTO "Wave" ("id", "start_number", "end_number") VALUES
	(1, 1, 3),
	(2, 4, 6),
	(3, 7, 9),
	(4, 10, 12);

-- Équipements de personnages : plusieurs équipements par personnage sauvegardé
INSERT OR IGNORE INTO "CharacterEquipment" ("id", "id_charactersave", "item_name") VALUES
	(1, 1, 'Bouclier de Bois'),
	(2, 1, 'Casque de Fer'),
	(3, 2, 'Bottes de Cuir'),
	(4, 2, 'Gantelets du Dragon'),
	(5, 3, 'Casque de Fer'),
	(6, 3, 'Armure du Dragon'),
	(7, 4, 'Bouclier de Bois'),
	(8, 4, 'Gantelets du Dragon'),
	(9, 5, 'Casque de Fer'),
	(10, 5, 'Bottes de Cuir'),
	(11, 6, 'Bottes de Cuir'),
	(12, 6, 'Armure du Dragon'),
	(13, 7, 'Bouclier de Bois'),
	(14, 7, 'Bottes de Cuir'),
	(15, 8, 'Casque de Fer'),
	(16, 8, 'Gantelets du Dragon'),
	(17, 9, 'Bouclier de Bois'),
	(18, 9, 'Armure du Dragon');

-- Sauvegardes de personnages : trois personnages dans l'équipe de chaque joueur
INSERT OR IGNORE INTO "CharacterSave" ("id", "name", "hp", "id_save") VALUES
	(1, 'Chevalier', 150, 1),
	(2, 'Mage', 90, 1),
	(3, 'Ranger', 110, 1),
	(4, 'Chevalier', 150, 2),
	(5, 'Mage', 90, 2),
	(6, 'Voleur', 100, 2),
	(7, 'Ranger', 110, 3),
	(8, 'Mage', 90, 3),
	(9, 'Voleur', 100, 3),
	(10, 'Ranger', 110, 1),
	(11, 'Chevalier', 150, 2),
	(12, 'Mage', 90, 2),
	(13, 'Ranger', 110, 2),
	(14, 'Chevalier', 150, 3),
	(15, 'Mage', 90, 3),
	(16, 'Ranger', 110, 3);

-- Personnages de base
INSERT OR IGNORE INTO "Character" ("name", "hp", "defense", "attack") VALUES
	('Chevalier', 150, 25, 30),
	('Mage', 90, 10, 45),
	('Ranger', 110, 15, 38),
	('Voleur', 100, 12, 42);

-- Sauvegardes de monstres
INSERT OR IGNORE INTO "MonsterSave" ("id", "name", "hp", "id_save") VALUES
	(1, 'Slime', 30, 1),
	(2, 'Gobelin', 55, 1),
	(3, 'Loup Noir', 45, 1),
	(4, 'Orc', 100, 2),
	(5, 'Squelette', 70, 2),
	(6, 'Dragon', 300, 3),
	(7, 'Orc', 100, 3);

-- Sauvegardes et inventaires
INSERT OR IGNORE INTO "Save" ("id", "player_name", "score", "current_wave") VALUES
	(1, 'Alice', 1250, 2),
	(2, 'Bob', 980, 15),
	(3, 'Chloe', 2100, 4);

-- Plusieurs objets dans chaque inventaire
INSERT OR IGNORE INTO "Inventory" ("id", "id_save", "item_name") VALUES
	(1, 1, 'Potion'),
	(2, 1, 'Casque de Fer'),
	(3, 1, 'Bouclier de Bois'),
	(4, 2, 'Grande Potion'),
	(5, 2, 'Bottes de Cuir'),
	(6, 2, 'Elixir de Mana'),
	(7, 3, 'Armure du Dragon'),
	(8, 3, 'Gantelets du Dragon'),
	(9, 3, 'Potion');

-- Classement
INSERT OR IGNORE INTO "Score" ("id", "value", "player_name") VALUES
	(1, 1250, 'Alice'),
	(2, 980, 'Bob'),
	(3, 2100, 'Chloe'),
	(4, 750, 'Dylan');

