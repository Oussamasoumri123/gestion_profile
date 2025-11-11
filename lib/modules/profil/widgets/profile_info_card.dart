import 'package:flutter/material.dart';
import '../models/user_model.dart';

class ProfileInfoCard extends StatelessWidget {
  final UserModel user;
  const ProfileInfoCard({super.key, required this.user});

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(flex: 3, child: Text(label, style: const TextStyle(color: Colors.grey))),
          Expanded(flex: 5, child: Text(value, style: const TextStyle(fontWeight: FontWeight.w500))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        child: Column(
          children: [
            _row('Email', user.email),
            _row('Âge', '${user.age} ans'),
            _row('Genre', user.gender),
            _row('Poids', user.weight != null ? '${user.weight} kg' : 'N/A'),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/view-progress', arguments: user.id);
                    },
                    child: const Text('Voir progrès'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/medicaments'); // Exemple d'intégration
                    },
                    child: const Text('Médicaments'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
