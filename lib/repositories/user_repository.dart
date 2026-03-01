import 'package:app_mvvm_ingc_esmt/models/user_model.dart';

abstract class UserRepository {
  Future<List<UserModel>> fetchAllUsers();
  Future<UserModel> fetchUser(int identifiant);
  Future<UserModel> updateUser(UserModel use);
  Future<UserModel> deleteUser(int identifiant);
}
