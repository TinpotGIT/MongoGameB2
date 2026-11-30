import pymongo
import os

from character import Character

client = pymongo.MongoClient(os.getenv("MONGO_URL"))

db = client["game_db"]
for char in db["characters"].find():
    test = Character(char["name"], char["hp"], char["hp"], char["attack"], char["defense"])
    print(test)