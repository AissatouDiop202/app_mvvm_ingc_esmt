import 'package:app_mvvm_ingc_esmt/app_state.dart';
import 'package:app_mvvm_ingc_esmt/repositories/api_user_repository.dart';
import 'package:app_mvvm_ingc_esmt/view_models/user_view_model.dart';
import 'package:flutter/material.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  late UserViewModel _uvm; //

  @override
  void initState() {
    super.initState();

    _uvm = UserViewModel(ApiUserRepository());

    _recupereUsers();
  }

  Future<void> _recupereUsers() async {
    setState(() {});
    await _uvm.chargementUtilisateurs();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Accueil"),
        actions: [
          IconButton(
            onPressed: () {
              print("Passe en mode Clair");
              AppState().themeChoisi =
                  ThemeMode.light; // Modification de la variable
              AppState().update(() {}); // Rebuilder toutes les pages abonnes
            },
            icon: Icon(Icons.light_mode),
          ),
          IconButton(
            onPressed: () {
              print("Passer en mode Sombre");
              AppState().themeChoisi = ThemeMode.dark;
              AppState().update(() {});
            },
            icon: Icon(Icons.dark_mode),
          ),
        ],
      ),
      body: Center(child: _buildBody(context)),
    );
  }

  Widget _buildBody(BuildContext context) {
    // 1. Chargement en cours, on affiche le chargeur
    if (_uvm.isLoading) {
      return CircularProgressIndicator();
    }

    // 2. Si erreur
    if (_uvm.erreur != null) {
      return Text(
        "Une erreur est survenue : ${_uvm.erreur!}",
        style: TextStyle(color: Theme.of(context).colorScheme.error),
      );
    }

    // 3. si liste vide
    if (_uvm.utilisateurs.isEmpty) {
      return Text("Aucun Utilisateur trouve");
    }
    // 4. Pas besoin d'un if, car a ce niveau, obligatoirement,
    // La variable utilisateurs contient des utilisateurs.
    // Donc, on retourne la listView
    return ListView.separated(
      itemBuilder: (context, index) {
        // Recuperation de l'utilisateur encours
        final user = _uvm.utilisateurs[index];
        return ListTile(
          title: Text(user.prenomNom),
          subtitle: Text(user.emailUtilisateur),
          leading: CircleAvatar(
            radius: 40,
            backgroundImage: NetworkImage(
              "https://i.pravatar.cc/160?img=${user.identifiant}",
            ),
          ),
        );
      },
      separatorBuilder: (context, index) => Divider(height: 3),
      itemCount: _uvm.utilisateurs.length,
    );
  }
}
