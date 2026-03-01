import 'dart:convert';

import 'package:app_mvvm_ingc_esmt/dto/user_dto.dart';
import 'package:app_mvvm_ingc_esmt/models/user_model.dart';
import 'package:app_mvvm_ingc_esmt/repositories/user_repository.dart';
import 'package:http/http.dart' as http;

class ApiUserRepository implements UserRepository {
  static const String _baseUrl = "https://jsonplaceholder.typicode.com";
  @override
  Future<UserModel> deleteUser(int identifiant) {
    // TODO: implement deleteUser
    throw UnimplementedError();
  }

  @override
  Future<List<UserModel>> fetchAllUsers() async {
    List<UserModel> users = [];
    try {
      final response = await http.get(Uri.parse("$_baseUrl/users"));
      if (response.statusCode == 200) {
        print(response.body);
        // Traitement avec UserDto, UserModel
        // important !!!

        // 1. Recuperation des resultats en Map<dynamic>
        final resultat = jsonDecode(response.body);

        // 2. Convertir le resultat en list<Map<String, dynamic>>
        List<Map<String, dynamic>> contenu = List<Map<String, dynamic>>.from(
          resultat,
        );

        // 3. Convertir contenu en list<UserModel>
        users = contenu.map((utilisateurEncours) {
          // 3.1 Convertir l' utilisateur en cours en DTO

          UserDto dto = UserDto.fromJson(utilisateurEncours);

          // 3.2. Convertir le Dto en model
          UserModel user = UserModel(
            identifiant: dto.id,
            prenomNom: dto.name,
            nomUtilisateur: dto.username,
            emailUtilisateur: dto.email,
          );

          // 3.3 on retourne le user model dans le list

          return user;
        }).toList();

        return users;
      } else {
        throw Exception("Erreur de chargement d'utilisateurs");
      }
    } catch (e) {
      print("Erreur de chargement");
      rethrow; // important !
    }
  }

  @override
  Future<UserModel> fetchUser(int identifiant) {
    // TODO: implement fetchUser
    throw UnimplementedError();
  }

  @override
  Future<UserModel> updateUser(UserModel use) {
    // TODO: implement updateUser
    throw UnimplementedError();
  }
}
