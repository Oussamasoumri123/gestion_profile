import 'package:flutter/material.dart';

class ViewProgressScreen extends StatelessWidget {
  const ViewProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final arg = ModalRoute.of(context)!.settings.arguments;
    final userId = arg is String ? arg : null;

    return Scaffold(
      appBar: AppBar(title: const Text('Historique & progrès')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: userId != null
              ? Text('Affichage de l\'historique pour l\'utilisateur: $userId')
              : const Text('Aucun utilisateur sélectionné'),
        ),
      ),
    );
  }
}
