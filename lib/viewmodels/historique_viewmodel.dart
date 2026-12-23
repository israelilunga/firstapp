import 'package:firstapp/data/models/historique_model.dart';
import 'package:flutter/foundation.dart';
import 'package:firstapp/data/repository/historique_repository.dart';

class HistoriqueViewModel extends ChangeNotifier {
  final _repository = HistoriqueRepository();

  List<HistoriqueModel> entrees = [];
  bool chargement = true;
  String? erreur;

  Future<void> charger() async {
    try {
      entrees = await _repository.lister();
    } catch (e) {
      debugPrint('Lecture historique : $e');
      erreur = 'Impossible de lire l’historique';
    }
    chargement = false;
    notifyListeners();
  }

  /// Exemple : 22/12/2026 à 10:05
  String formaterDate(DateTime d) {
    String deux(int n) => n.toString().padLeft(2, '0');
    return '${deux(d.day)}/${deux(d.month)}/${d.year} '
        'à ${deux(d.hour)}:${deux(d.minute)}';
  }
}