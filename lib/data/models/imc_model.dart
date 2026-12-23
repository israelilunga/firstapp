enum CategoriesImc  { Insuffisant, normal, surpoids, obesite, obesiteModere }

class ImcModel{

  const ImcModel({required this.masseKg, required this.tailleM});

  final double masseKg;
  final double tailleM;
  double get valeur => masseKg / (tailleM * tailleM);

      CategoriesImc get categorie {
        if (valeur < 18.5) return CategoriesImc.Insuffisant;
        if (valeur < 25) return CategoriesImc.normal;
        if (valeur < 30) return CategoriesImc.surpoids;
        if (valeur < 35) return CategoriesImc.obesite;
        return CategoriesImc.obesiteModere;
      }

}
