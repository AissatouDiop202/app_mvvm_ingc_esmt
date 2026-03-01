// sans utilisateurs de provider
import 'package:app_mvvm_ingc_esmt/models/user_model.dart';
import 'package:app_mvvm_ingc_esmt/repositories/user_repository.dart';

class UserViewModel {
  final UserRepository repository; // polymorphisme

  UserViewModel(this.repository);

  // Declare des variables d'etat qui gere l'affichage
  List<UserModel> utilisateurs = [];

  String? erreur;

  bool isLoading = false;

  Future<void> chargementUtilisateurs() async {
    erreur = null;
    isLoading = true;
    try {
      utilisateurs = await repository.fetchAllUsers(); //
    } catch (e) {
      erreur = e.toString();
      isLoading = false;
    } finally {
      isLoading = false;
    }
  }
}
