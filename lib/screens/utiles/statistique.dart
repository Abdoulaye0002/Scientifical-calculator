import 'dart:math';

class Statistique {
  double moyenne(List<double> data){
    if(data.isEmpty){
      throw Exception("Veuillez saisir les données");
    }

    // (x1 + x2 + ... + xn) / n

    int n = data.length;
    double moyen = 0;
    for(double i in data){
      moyen += i; 
    }

    double moyenn = moyen/n;
    return moyenn;
  }

  double mediane(List<double> data){
    if(data.isEmpty){
      throw Exception("Veuillez saisir les données");
    }
    data.sort((a, b) => a.compareTo(b),);

    double nbrMedia = data.length /2;
    double median = 0;
    if(nbrMedia % 1 == 0){
      double nbr1 = nbrMedia;
      double nbr2 = nbrMedia - 1;
      median = (data[nbr2.toInt()] + data[nbr1.toInt()])/2; 
    }else if(nbrMedia % 1 != 0){
      int nbr = data.length ~/ 2;
      median = data[nbr].toDouble();
    }
    return median;
  }

  double ecartType(List<double> data){
    //Distances à la moyenne : (12-13), (15-13), (8-13), (17-13), (13-13)
    //                         = -1, 2, -5, 4, 0
    // Distances au carré : 1, 4, 25, 16, 0
    // Moyenne des carrés (variance) : (1+4+25+16+0) / 5 = 46/5 = 9.2=
    // Écart-type = √9.2 ≈ 3.03

    // écart-type = √( moyenne( (xi - moyenne)² ) )

    double moy = moyenne(data);

    List<double> distanMoy = [];
    for(double i in data){
      double distan = i - moy;
      distanMoy.add(distan);
    } 

    List<double> distanMoycaree = [];
    for(double i in distanMoy){
      var distancaree = pow(i, 2);
      distanMoycaree.add(distancaree.toDouble());
    }

    double variance = moyenne(distanMoycaree);
    double ecart = sqrt(variance);

    return ecart;
  }
}

void main(){
  List<double> data = [2, 4, 6];
  Statistique stat = Statistique();
  print(stat.moyenne(data));
  print(stat.mediane(data));
  print(stat.ecartType(data));
}