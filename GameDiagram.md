```mermaid
erDiagram
	Effect }o--|| Item : references
	MonsterDrops }o--|| Monster : references
	MonsterDrops }o--|| Item : references
	Rarity ||--o{ Item : references
	Wave ||--o{ WaveMonsters : references
	WaveMonsters }o--|| Monster : references
	Character ||--|| CharacterSave : references
	MonsterSave ||--|| Monster : references
	Save ||--o{ MonsterSave : references
	Save ||--o{ CharacterSave : references
	CharacterEquipment }o--|| Item : references
	Inventory ||--|| Save : references
	Inventory }o--|| Item : references
	CharacterEquipment }o--|| CharacterSave : references

	Character {
		TEXT(65535) name
		INTEGER hp
		INTEGER defense
		INTEGER attack
	}

	Difficulty {
		INTEGER lap
		NUMERIC health_multiplier
		NUMERIC defense_multiplier
		NUMERIC attack_multiplier
		NUMERIC item_multiplier
	}

	Item {
		TEXT(65535) name
		TEXT(65535) item_type
		TEXT(65535) rarity
		BOOLEAN consumable
	}

	Effect {
		INTEGER id
		TEXT(65535) type
		INTEGER value
		TEXT(65535) item_name
	}

	Monster {
		TEXT(65535) name
		INTEGER hp
		INTEGER defense
		INTEGER attack
	}

	MonsterDrops {
		INTEGER id
		TEXT(65535) monster_name
		TEXT(65535) item_name
	}

	Rarity {
		TEXT(65535) name
		NUMERIC drop_rate
	}

	Wave {
		INTEGER id
		INTEGER start_number
		INTEGER end_number
	}

	WaveMonsters {
		INTEGER id
		TEXT(65535) monster_name
		INTEGER wave_id
	}

	Save {
		INTEGER id
		TEXT(65535) player_name
		INTEGER score
	}

	CharacterSave {
		INTEGER id
		TEXT(65535) name
		INTEGER hp
		INTEGER id_save
	}

	MonsterSave {
		INTEGER id
		TEXT(65535) name
		INTEGER hp
		INTEGER id_save
	}

	Score {
		INTEGER id
		INTEGER value
		TEXT(65535) player_name
	}

	CharacterEquipment {
		INTEGER id
		INTEGER id_charactersave
		TEXT(65535) item_name
	}

	Inventory {
		INTEGER id_save
		TEXT(65535) item_name
	}
```