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
	PRIMARY KEY("id"),
	FOREIGN KEY ("id") REFERENCES "MonsterSave"("id_save")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY ("id") REFERENCES "CharacterSave"("id_save")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "CharacterSave" (
	"name" TEXT NOT NULL,
	"hp" INTEGER,
	"id_save" INTEGER,
	PRIMARY KEY("name"),
	FOREIGN KEY ("name") REFERENCES "CharacterEquipment"("character_name")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "MonsterSave" (
	"name" TEXT NOT NULL,
	"hp" INTEGER,
	"id_save" INTEGER,
	PRIMARY KEY("name"),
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
	"character_name" TEXT,
	"item_name" TEXT,
	PRIMARY KEY("id"),
	FOREIGN KEY ("item_name") REFERENCES "Item"("name")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "Inventory" (
	"id_save" INTEGER NOT NULL,
	"item_name" TEXT,
	PRIMARY KEY("id_save"),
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
	('Épée de Fer', 'weapon', 'Common', 0),
	('Bouclier de Bois', 'armor', 'Common', 0),
	('Épée Légendaire', 'weapon', 'Legendary', 0),
	('Anneau de Force', 'accessory', 'Rare', 0),
	('Elixir de Mana', 'consumable', 'Rare', 1),
	('Armure du Dragon', 'armor', 'Legendary', 0),
	('Lame Fantôme', 'weapon', 'Epic', 0);

INSERT OR IGNORE INTO "Rarity" ("name", "drop_rate") VALUES
	('Common', 0.60),
	('Rare', 0.30),
	('Epic', 0.08),
	('Legendary', 0.02);

-- Effets des objets
INSERT OR IGNORE INTO "Effect" ("id", "type", "value", "item_name") VALUES
	(1, 'heal', 50, 'Potion'),
	(2, 'heal', 120, 'Grande Potion'),
	(3, 'attack', 15, 'Épée de Fer'),
	(4, 'defense', 10, 'Bouclier de Bois'),
	(5, 'attack', 50, 'Épée Légendaire'),
	(6, 'attack', 25, 'Anneau de Force'),
	(7, 'mana', 80, 'Elixir de Mana'),
	(8, 'defense', 60, 'Armure du Dragon'),
	(9, 'attack', 35, 'Lame Fantôme');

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
	(2, 'Gobelin', 'Épée de Fer'),
	(3, 'Gobelin', 'Bouclier de Bois'),
	(4, 'Orc', 'Anneau de Force'),
	(5, 'Squelette', 'Grande Potion'),
	(6, 'Dragon', 'Épée Légendaire'),
	(7, 'Dragon', 'Armure du Dragon'),
	(8, 'Loup Noir', 'Elixir de Mana'),
	(9, 'Dragon', 'Lame Fantôme');

-- Vagues
INSERT OR IGNORE INTO "WaveMonsters" ("id", "monster_name", "wave_id") VALUES
	(1, 'Slime', 1),
	(2, 'Loup Noir', 1),
	(3, 'Gobelin', 2),
	(4, 'Squelette', 2),
	(5, 'Orc', 3),
	(6, 'Gobelin', 3),
	(7, 'Dragon', 4);

INSERT OR IGNORE INTO "Wave" ("id", "start_number", "end_number") VALUES
	(1, 1, 3),
	(2, 4, 6),
	(3, 7, 9),
	(4, 10, 12);

-- Inventaires de personnages
INSERT OR IGNORE INTO "CharacterEquipment" ("id", "character_name", "item_name") VALUES
	(1, 'Chevalier', 'Épée de Fer'),
	(2, 'Chevalier', 'Bouclier de Bois'),
	(3, 'Mage', 'Lame Fantôme'),
	(4, 'Ranger', 'Bouclier de Bois'),
	(5, 'Voleur', 'Anneau de Force');

-- Sauvegardes de personnages
INSERT OR IGNORE INTO "CharacterSave" ("name", "hp", "id_save") VALUES
	('Chevalier', 150, 1),
	('Mage', 90, 2),
	('Ranger', 110, 3);

-- Personnages de base
INSERT OR IGNORE INTO "Character" ("name", "hp", "defense", "attack") VALUES
	('Chevalier', 150, 25, 30),
	('Mage', 90, 10, 45),
	('Ranger', 110, 15, 38),
	('Voleur', 100, 12, 42);

-- Sauvegardes de monstres
INSERT OR IGNORE INTO "MonsterSave" ("name", "hp", "id_save") VALUES
	('Slime', 30, 1),
	('Gobelin', 55, 1),
	('Orc', 100, 2),
	('Dragon', 300, 3);

-- Sauvegardes et inventaires
INSERT OR IGNORE INTO "Save" ("id", "player_name", "score") VALUES
	(1, 'Alice', 1250),
	(2, 'Bob', 980),
	(3, 'Chloe', 2100);

INSERT OR IGNORE INTO "Inventory" ("id_save", "item_name") VALUES
	(1, 'Potion'),
	(2, 'Elixir de Mana'),
	(3, 'Grande Potion');

-- Classement
INSERT OR IGNORE INTO "Score" ("id", "value", "player_name") VALUES
	(1, 1250, 'Alice'),
	(2, 980, 'Bob'),
	(3, 2100, 'Chloe'),
	(4, 750, 'Dylan');