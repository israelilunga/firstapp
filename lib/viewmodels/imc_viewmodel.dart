import 'package:firstapp/data/models/historique_model.dart';
import 'package:flutter/foundation.dart';

import '../data/models/imc_model.dart';
import '../data/repository/historique_repository.dart';



class ImcViewModel extends ChangeNotifier {
  final _repository = HistoriqueRepository();
  ImcModel? _resultat;
  String? _erreurMasse;
  String? _erreurTaille;

  String? get erreurMasse => _erreurMasse;
  String? get erreurTaille => _erreurTaille;

  /// Retourne true si le calcul a réussi.
  bool calculer(String masseSaisie, String tailleSaisie) {
    final masse = _lire(masseSaisie);
    final tailleCm = _lire(tailleSaisie);

    _erreurMasse = (masse == null || masse < 20 || masse > 300)
        ? 'Entrez une masse entre 20 et 300 kg'
        : null;
    _erreurTaille = (tailleCm == null || tailleCm < 100 || tailleCm > 250)
        ? 'Entrez une taille entre 100 et 250 cm'
        : null;

    final valide = _erreurMasse == null && _erreurTaille == null;
    _resultat =
    valide ? ImcModel(masseKg: masse!, tailleM: tailleCm! / 100) : null;
    notifyListeners();
    if (valide) _enregistrer(_resultat!);
    return valide;
  }

  // Accepte "70,5" comme "70.5".
  double? _lire(String texte) =>
      double.tryParse(texte.trim().replaceAll(',', '.'));

  String get imcTexte => _resultat?.valeur.toStringAsFixed(1) ?? '--';

  String get categorieTexte =>
      _resultat == null ? '' : libelleCategorie(_resultat!.categorie);

  List<String> get conseils =>
      _resultat == null ? const [] : conseilsPour(_resultat!.categorie);

  Future<void> _enregistrer(ImcModel imc) async {
    try {
      await _repository
          .ajouter(HistoriqueModel(date: DateTime.now(), imc: imc));
    } catch (e) {
      debugPrint('Enregistrement historique : $e');
    }
  }
}

String libelleCategorie(CategoriesImc categorie) => switch (categorie) {
  CategoriesImc.Insuffisant => 'Insuffisance pondérale',
  CategoriesImc.normal => 'Corpulence normale',
  CategoriesImc.surpoids => 'Surpoids',
  CategoriesImc.obesite => 'Obésité',
  CategoriesImc.obesiteModere => 'Obésité Modéré',
};

List<String> conseilsPour(CategoriesImc categorie) => switch (categorie) {
  CategoriesImc.Insuffisant => const [
    'Prenez des repas réguliers et variés.',
    'Ajoutez des protéines : haricots, poisson, œufs, arachides.',
    'Consultez un médecin, surtout si la perte de poids est involontaire.',
  ],
  CategoriesImc.normal => const [
    'Gardez une alimentation équilibrée.',
    'Bougez au moins 30 minutes par jour, 5 jours par semaine.',
    'Dormez suffisamment et buvez de l’eau.',
  ],
  CategoriesImc.surpoids => const [
    'Limitez les boissons sucrées et les fritures.',
    'Mangez plus de légumes et de fruits.',
    'Marchez chaque jour et augmentez l’effort progressivement.',
  ],
  CategoriesImc.obesite => const [
    'Consultez un médecin pour un suivi adapté.',
    'Commencez par une activité douce, comme la marche.',
    'Faites des changements progressifs, sans régime extrême.',
  ],
  CategoriesImc.obesiteModere => const [
    'Consultez un médecin pour une intervension d\'urgence.',
    'Commencez par une activité douce, comme la marche.',
    'Faites des changements progressifs, respectez scrupuleusement les conseils du medecin. ',
  ],
};