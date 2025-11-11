import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../servies/profile_service.dart';
import '../widgets/edit_field.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final ProfileService _service = ProfileService();

  late UserModel user;
  late TextEditingController _firstNameCtrl;
  late TextEditingController _lastNameCtrl;
  late TextEditingController _emailCtrl;
  late TextEditingController _ageCtrl;
  late TextEditingController _genderCtrl;
  late TextEditingController _weightCtrl;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final arg = ModalRoute.of(context)!.settings.arguments;
    if (arg is UserModel) {
      user = arg;
      _firstNameCtrl = TextEditingController(text: user.firstName);
      _lastNameCtrl = TextEditingController(text: user.lastName);
      _emailCtrl = TextEditingController(text: user.email);
      _ageCtrl = TextEditingController(text: user.age.toString());
      _genderCtrl = TextEditingController(text: user.gender);
      _weightCtrl = TextEditingController(text: user.weight?.toString() ?? '');
    } else {
      // Si pas d'argument, on ferme
      Navigator.pop(context);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final updated = UserModel(
      id: user.id,
      firstName: _firstNameCtrl.text.trim(),
      lastName: _lastNameCtrl.text.trim(),
      age: int.tryParse(_ageCtrl.text.trim()) ?? user.age,
      gender: _genderCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      password: user.password,
      addictionType: user.addictionType,
      profileImage: user.profileImage,
      weight: double.tryParse(_weightCtrl.text.trim()) ?? user.weight,
    );

    final ok = await _service.updateUser(updated);
    if (ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profil mis à jour')));
      Navigator.pop(context, true); // renvoie true pour déclencher refresh
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Erreur lors de la mise à jour')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // controllers déjà initialisés dans didChangeDependencies
    return Scaffold(
      appBar: AppBar(title: const Text('Modifier le profil')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              EditField(label: 'Prénom', controller: _firstNameCtrl),
              EditField(label: 'Nom', controller: _lastNameCtrl),
              EditField(label: 'Email', controller: _emailCtrl, keyboardType: TextInputType.emailAddress),
              EditField(label: 'Âge', controller: _ageCtrl, keyboardType: TextInputType.number),
              EditField(label: 'Genre', controller: _genderCtrl),
              EditField(label: 'Poids (kg)', controller: _weightCtrl, keyboardType: TextInputType.number),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _save,
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                  child: Text('Enregistrer', style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
