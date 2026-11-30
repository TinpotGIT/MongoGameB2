from player import Player
from vague import Vague
from pymongo import MongoClient

class Game():
    player: Player
    mongoClient: MongoClient
    vague: Vague

    def __init__(self, player, mongoClient, vague):
        self.player = player
        self.mongoClient = mongoClient
        self.vague = vague

    # def launch_game():
    #   nom = demander au joueur son pseudo
    #   créer un nouveau Player avec le nom mais un score, team et inventaire vide
    #   database = client["game_db"]
    #   char_list = []
    #   characters = database["characters"]
    #   for each character in characters:
    #       char_list.append(Character(character["nom"], ...))
    #   player.create_team()

    def launch_game(self):
        name = input("What is your name? : ")
        db = self.mongoClient["game_db"]