import 'package:flutter/material.dart';

import '../viewmodels/imc_viewmodel.dart';

class ResultatView extends StatelessWidget {
  const ResultatView({super.key, required this.viewModel});

  final ImcViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Votre résultat')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(viewModel.imcTexte,
              textAlign: TextAlign.center, style: styles.displayLarge),
          Text(viewModel.categorieTexte,
              textAlign: TextAlign.center, style: styles.titleLarge),
          const SizedBox(height: 32),
          Text('Conseils', style: styles.titleMedium),
          for (final conseil in viewModel.conseils)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.check_circle_outline),
              title: Text(conseil),
            ),
          const SizedBox(height: 16),
          Text(
            'L’IMC est un indicateur pour les adultes. Il ne remplace pas '
                'un avis médical (grossesse, sportifs très musclés, etc.).',
            style: styles.bodySmall,
          ),
        ],
      ),
    );
  }
}