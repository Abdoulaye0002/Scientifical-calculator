import 'package:flutter/material.dart';

class NotionsScreen extends StatelessWidget {
  const NotionsScreen({super.key});

  static const List<Map<String, String>> sections = [
    {
      "titre": "Priorité des opérations",
      "contenu":
          "En mathématiques, une expression comme 2 + 3 × 5 n'a qu'un seul résultat correct "
          "grâce à un ordre de calcul universel : d'abord les parenthèses, puis les puissances, "
          "puis les multiplications et divisions (de gauche à droite), enfin les additions et "
          "soustractions (de gauche à droite). Ainsi 2 + 3 × 5 = 2 + 15 = 17, et non 25. "
          "Les parenthèses servent justement à forcer un ordre différent : (2 + 3) × 5 = 25.",
    },
    {
      "titre": "Racine carrée et puissances",
      "contenu":
          "La puissance xⁿ signifie multiplier x par lui-même n fois (ex. 2³ = 2×2×2 = 8). "
          "La racine carrée √x est l'opération inverse de la puissance 2 : elle cherche le nombre "
          "qui, multiplié par lui-même, donne x (√16 = 4 car 4×4 = 16). Une racine carrée n'existe "
          "pas (dans les nombres réels) pour un nombre négatif, car aucun nombre réel multiplié "
          "par lui-même ne peut donner un résultat négatif.",
    },
    {
      "titre": "Trigonométrie : sin, cos, tan",
      "contenu":
          "Dans un triangle rectangle, pour un angle donné : sin(angle) = côté opposé / hypoténuse, "
          "cos(angle) = côté adjacent / hypoténuse, tan(angle) = côté opposé / côté adjacent "
          "(donc tan = sin/cos). Ces rapports ne dépendent que de l'angle, pas de la taille du "
          "triangle. On les utilise pour calculer une longueur ou un angle inconnu dès qu'on "
          "connaît un angle et un côté (ou deux côtés) d'un triangle rectangle.",
    },
    {
      "titre": "Logarithmes : log et ln",
      "contenu":
          "Le logarithme est l'opération inverse de la puissance : log(x) (base 10) répond à la "
          "question « 10 puissance combien donne x ? » (log(100) = 2 car 10² = 100). ln(x) fait "
          "pareil mais avec la base e ≈ 2,718 (constante mathématique naturelle). Les logarithmes "
          "transforment les multiplications en additions (log(a×b) = log(a) + log(b)), ce qui "
          "explique leur usage historique pour simplifier les calculs, et aujourd'hui pour mesurer "
          "des grandeurs qui varient sur une très large échelle (pH, décibels, magnitude sismique).",
    },
    {
      "titre": "Factorielle",
      "contenu":
          "n! (factorielle de n) est le produit de tous les entiers de 1 à n : 5! = 1×2×3×4×5 = 120. "
          "Elle compte le nombre de façons différentes d'ordonner n objets distincts — par exemple, "
          "5 livres peuvent être rangés sur une étagère de 120 façons différentes. Par convention, "
          "0! = 1.",
    },
    {
      "titre": "Combinaisons et permutations",
      "contenu":
          "Ces deux notions comptent des façons de choisir k éléments parmi n, mais différemment. "
          "La permutation P(n,k) = n!/(n-k)! compte les façons de choisir k éléments EN TENANT "
          "COMPTE DE L'ORDRE (ex. classer 1er, 2ème, 3ème parmi 5 coureurs). La combinaison "
          "C(n,k) = n!/(k!×(n-k)!) compte les façons de choisir k éléments SANS TENIR COMPTE DE "
          "L'ORDRE (ex. choisir 3 fruits parmi 5, peu importe l'ordre du choix). La combinaison "
          "est donc toujours plus petite ou égale à la permutation pour les mêmes n et k.",
    },
    {
      "titre": "Équations du second degré",
      "contenu":
          "Une équation ax² + bx + c = 0 se résout grâce au discriminant Δ = b² - 4ac, qui indique "
          "le nombre de solutions réelles : si Δ > 0, deux solutions distinctes "
          "x = (-b ± √Δ) / (2a) ; si Δ = 0, une seule solution x = -b / (2a) ; si Δ < 0, aucune "
          "solution réelle (les solutions existent mais dans les nombres complexes, hors du "
          "programme ici). Géométriquement, ces solutions sont les points où la courbe (une "
          "parabole) coupe l'axe horizontal.",
    },
    {
      "titre": "Matrices",
      "contenu":
          "Une matrice est un tableau de nombres organisé en lignes et colonnes, utilisé pour "
          "représenter des systèmes d'équations, des transformations géométriques, ou des données "
          "structurées. L'addition/soustraction se fait case par case, et exige deux matrices de "
          "même taille. La multiplication combine lignes de la première matrice avec colonnes de "
          "la seconde (le nombre de colonnes de A doit égaler le nombre de lignes de B). Le "
          "déterminant est un nombre unique calculé à partir d'une matrice carrée, qui indique "
          "notamment si la matrice est inversible (déterminant ≠ 0).",
    },
    {
      "titre": "Statistiques : moyenne, médiane, écart-type",
      "contenu":
          "La moyenne est la somme des valeurs divisée par leur nombre — elle résume la tendance "
          "centrale mais peut être faussée par des valeurs extrêmes. La médiane est la valeur du "
          "milieu une fois les données triées (ou la moyenne des deux valeurs centrales si le "
          "nombre de données est pair) — elle résiste mieux aux valeurs extrêmes. L'écart-type "
          "mesure la dispersion des données autour de la moyenne : plus il est grand, plus les "
          "valeurs sont étalées ; plus il est proche de 0, plus elles sont regroupées autour de "
          "la moyenne.",
    },
    {
      "titre": "Système international d'unités (SI)",
      "contenu":
          "Le SI définit 7 unités de base à partir desquelles toutes les autres unités physiques "
          "se construisent : le mètre (m, longueur), le kilogramme (kg, masse), la seconde (s, "
          "temps), l'ampère (A, courant électrique), le kelvin (K, température), la mole (mol, "
          "quantité de matière) et la candela (cd, intensité lumineuse). Par exemple, la vitesse "
          "s'exprime en m/s (mètres par seconde), combinaison des unités de longueur et de temps.",
    },
    {
      "titre": "Tableau périodique — aperçu",
      "contenu":
          "Le tableau périodique classe les éléments chimiques par numéro atomique croissant "
          "(nombre de protons dans le noyau). Les éléments d'une même colonne (famille) partagent "
          "des propriétés chimiques similaires. Exemples fréquents : H (Hydrogène, 1), C (Carbone, "
          "6), O (Oxygène, 8), Na (Sodium, 11), Fe (Fer, 26). // TODO : si tu veux un vrai tableau "
          "consultable (pas juste ce résumé), dis-le-moi — ça demande une structure de données "
          "séparée (liste des 118 éléments) et un affichage adapté (grille plutôt que texte).",
    },
  ];
    // TODO : ajoute ici tes sections "Système international d'unités",
    // "Tableau des éléments chimiques", etc. — même structure {titre, contenu}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 39, 39, 39),
      appBar: AppBar(
        title: Text("Notions scientifiques", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color.fromARGB(162, 68, 137, 255),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: ListView(
        children: sections.map((section) {
          return ExpansionTile(
            title: Text(section["titre"]!, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            iconColor: Colors.white,
            collapsedIconColor: Colors.white,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(section["contenu"]!, style: TextStyle(color: Colors.white70)),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}