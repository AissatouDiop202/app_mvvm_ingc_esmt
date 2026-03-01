class UserModel {
  final int _identifiant;
  String _prenomNom;
  String _nomUtilisateur;
  String _emailUtilisateur;

  UserModel({
    required int identifiant,
    required String prenomNom,
    required String nomUtilisateur,
    required String emailUtilisateur,
  }) : _identifiant = identifiant,
       _prenomNom = prenomNom,
       _nomUtilisateur = nomUtilisateur,
       _emailUtilisateur = emailUtilisateur {
    // Regles metier
    _validationIdentifiant(_identifiant);
    _validationPrenomNom(_prenomNom);
    _validationNomUtilisateur(_nomUtilisateur);
    _validationEmailUtilisateur(_emailUtilisateur);
  }

  // Regles metier prives
  _validationIdentifiant(int identifiant) {
    if (identifiant < 0) {
      throw Exception("Identifiant ne peux pas etre inferieur a zero");
    }
  }

  _validationPrenomNom(String prenomNom) {
    if (prenomNom.trim().isEmpty) {
      throw Exception("Le prenom et le nom ne doivent pas etre vide");
    }
  }

  _validationNomUtilisateur(String nomUtilisateur) {
    if (nomUtilisateur.trim().contains(' ')) {
      throw Exception("Le nom d'utilisateur ne doit pas contenir de l'espace");
    }
  }

  _validationEmailUtilisateur(String emailUtilisateur) {
    if (!emailUtilisateur.trim().contains("@")) {
      throw Exception("L'adresse mail doit contenir l'@");
    }
  }

  // Les getters
  int get identifiant => _identifiant;
  String get prenomNom => _prenomNom;
  String get nomUtilisateur => _nomUtilisateur;
  String get emailUtilisateur => _emailUtilisateur;

  // Les methodes metier
  void changerPrenomNom(String nouveauPrenomNom) {
    _validationPrenomNom(nouveauPrenomNom);
    _prenomNom = nouveauPrenomNom;
  }

  void changerNomUtilisateur(String nouveauNomUtilisateur) {
    _validationNomUtilisateur(nouveauNomUtilisateur);
    _nomUtilisateur = nouveauNomUtilisateur;
  }

  void changerEmailUtilisateur(String nouvelEmailUtilisateur) {
    _validationEmailUtilisateur(nouvelEmailUtilisateur);
    _emailUtilisateur = nouvelEmailUtilisateur;
  }
}
