class  Matrix{
  List<List<double>> data;
  int lignes;
  int colonnes;
  Matrix(this.data) : lignes = data.length, colonnes = data[0].length;

  Matrix addition (Matrix donnees){
    List<List<double>> resultat = [];
    if(lignes == donnees.lignes && colonnes == donnees.colonnes){
      for(int i = 0; i < lignes; i++){
        List<double> lignesResultat = [];
        for(int j = 0; j < colonnes; j++){
          lignesResultat.add(data[i][j] + donnees.data[i][j]);
        }
        resultat.add(lignesResultat);
      } 
    }else{
      throw Exception("Matrices de taille different!");
    }
    return Matrix(resultat);
  }

    Matrix soustraction (Matrix donnees){
    List<List<double>> resultat = [];
    if(lignes == donnees.lignes && colonnes == donnees.colonnes){
      for(int i = 0; i < lignes; i++){
        List<double> lignesResultat = [];
        for(int j = 0; j < colonnes; j++){
          lignesResultat.add(data[i][j] - donnees.data[i][j]);
        }
        resultat.add(lignesResultat);
      } 
    }else{
      throw Exception("Matrices de taille different!");
    }
    return Matrix(resultat);
  }

    Matrix multiplication (Matrix donnees){

    List<List<double>> resultat = [];
    
    if(colonnes == donnees.lignes){
      for(int i = 0; i < lignes; i++){
        List<double> lignesResultat = [];
        for(int j = 0; j < donnees.colonnes; j++){
          double somme = 0;
          for(int k = 0; k < colonnes; k ++){
            somme += data[i][k] * donnees.data[k][j];
          }
          lignesResultat.add(somme);
        }
        resultat.add(lignesResultat);
      } 
    }
    else{
      throw Exception("Matrices invalides");
    }
    return Matrix(resultat);
  }

  double determinant (){

    
    if(colonnes == lignes){
      if(lignes == 2 && colonnes == 2){

        double det = (data[0][0] * data[1][1]) - (data[0][1] * data[1][0]);
        return det;
      }
      if(lignes == 3 && colonnes == 3){
        //déterminant = a(ei − fh) − b(di − fg) + c(dh − eg)
        double a = data[0][0], b = data[0][1], c = data[0][2],
               d = data[1][0], e = data[1][1], f = data[1][2],
               g = data[2][0], h = data[2][1], i = data[2][2];
        
        double det = a*(e*i - f*h) - b*(d*i - f*g) + c*(d*h - e*g);
        return det;
      }
      throw Exception("Seulement les matrices 2x2 et 3x3");
    }else{
      throw Exception("Matrices invalides");
    }
  }
}

void main(){

  Matrix a = Matrix([[1,2],[3,4]]);
  Matrix b = Matrix([[5,6],[7,8]]);

  print(a.multiplication(b).data);
}