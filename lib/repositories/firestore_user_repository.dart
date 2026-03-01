import 'package:app_mvvm_ingc_esmt/models/user_model.dart';
import 'package:app_mvvm_ingc_esmt/repositories/user_repository.dart';

class FirestoreUserRepository implements UserRepository {
  @override
  Future<UserModel> deleteUser(int identifiant) {
    // TODO: implement deleteUser
    throw UnimplementedError();
  }

  @override
  Future<List<UserModel>> fetchAllUsers() {
    // TODO: implement fetchAllUsers
    // Recuperation des donnes depuis firestore
    throw UnimplementedError();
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
