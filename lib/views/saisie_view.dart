import 'package:flutter/material.dart';

import '../viewmodels/imc_viewmodel.dart';
import 'historique_view.dart';
import 'resultat_view.dart';

class SaisieView extends StatefulWidget {
  const SaisieView({super.key});

  @override
  State<SaisieView> createState() => _SaisieViewState();
}

class _SaisieViewState extends State<SaisieView> {
  final _viewModel = ImcViewModel();
  final _masse = TextEditingController();
  final _taille = TextEditingController();

  @override
  void dispose() {
    _viewModel.dispose();
    _masse.dispose();
    _taille.dispose();
    super.dispose();
  }

  void _voirResultat() {
    if (!_viewModel.calculer(_masse.text, _taille.text)) return;
    FocusScope.of(context).unfocus();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ResultatView(viewModel: _viewModel)),
    );
  }

  @override
  Widget build(BuildContext context) {
    const clavier = TextInputType.numberWithOptions(decimal: true);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calcul de l’IMC'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            tooltip: 'Historique',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const HistoriqueView()),
            ),
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(24),
          children: [
            TextField(
              controller: _masse,
              keyboardType: clavier,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                labelText: 'Masse',
                suffixText: 'kg',
                border: const OutlineInputBorder(),
                errorText: _viewModel.erreurMasse,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _taille,
              keyboardType: clavier,
              onSubmitted: (_) => _voirResultat(),
              decoration: InputDecoration(
                labelText: 'Taille',
                suffixText: 'cm',
                border: const OutlineInputBorder(),
                errorText: _viewModel.erreurTaille,
              ),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _voirResultat,
              child: const Text('Voir le résultat'),
            ),
          ],
        ),
      ),
    );
  }
}