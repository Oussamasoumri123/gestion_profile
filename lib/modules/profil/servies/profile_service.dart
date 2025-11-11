import '../models/user_model.dart';

class ProfileService {
  /// Simule un appel API pour récupérer un utilisateur
  Future<UserModel> getUserById(String id) async {
    await Future.delayed(const Duration(seconds: 1));
    return UserModel(
      id: id,
      firstName: "Amine",
      lastName: "Ben Salah",
      age: 28,
      gender: "Homme",
      email: "amine@example.com",
      password: "1234",
      addictionType: "Tabac",
      weight: 70.5,
      profileImage: null,
    );
  }

  /// Simule une mise à jour utilisateur
  Future<bool> updateUser(UserModel user) async {
    await Future.delayed(const Duration(seconds: 1));
    // retourne true si succès
    return true;
  }

  /// Simule une suppression de compte
  Future<bool> deleteAccount(String id) async {
    await Future.delayed(const Duration(seconds: 1));
    // retourne true si suppression réussie
    return true;
  }
}
