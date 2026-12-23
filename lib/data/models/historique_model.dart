import 'imc_model.dart';

/// Un calcul enregistré. Catégorie et conseils se déduisent de l'IMC.
class HistoriqueModel {
  const HistoriqueModel({required this.date, required this.imc});

  final DateTime date;
  final ImcModel imc;

  Map<String, Object> toMap() => {
    'date': date.millisecondsSinceEpoch,
    'masse': imc.masseKg,
    'taille': imc.tailleM,
  };

  factory HistoriqueModel.fromMap(Map<String, Object?> map) => HistoriqueModel(
    date: DateTime.fromMillisecondsSinceEpoch(map['date'] as int),
    imc: ImcModel(
      masseKg: (map['masse'] as num).toDouble(),
      tailleM: (map['taille'] as num).toDouble(),
    ),
  );
}