import 'package:flutter/material.dart';

import '../viewmodels/historique_viewmodel.dart';
import '../viewmodels/imc_viewmodel.dart';

class HistoriqueView extends StatefulWidget {
  const HistoriqueView({super.key});

  @override
  State<HistoriqueView> createState() => _HistoriqueViewState();
}

class _HistoriqueViewState extends State<HistoriqueView> {
  final _viewModel = HistoriqueViewModel();

  @override
  void initState() {
    super.initState();
    _viewModel.charger();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Historique')),
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) {
          if (_viewModel.chargement) {
            return const Center(child: CircularProgressIndicator());
          }
          if (_viewModel.erreur != null) {
            return Center(child: Text(_viewModel.erreur!));
          }
          if (_viewModel.entrees.isEmpty) {
            return const Center(child: Text('Aucun calcul enregistré'));
          }
          return ListView.builder(
            itemCount: _viewModel.entrees.length,
            itemBuilder: (context, i) {
              final entree = _viewModel.entrees[i];
              final categorie = entree.imc.categorie;
              return ExpansionTile(
                title: Text('IMC ${entree.imc.valeur.toStringAsFixed(1)} : '
                    '${libelleCategorie(categorie)}'),
                subtitle: Text(_viewModel.formaterDate(entree.date)),
                children: [
                  for (final conseil in conseilsPour(categorie))
                    ListTile(
                      leading: const Icon(Icons.check_circle_outline),
                      title: Text(conseil),
                    ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}