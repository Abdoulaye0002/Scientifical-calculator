
class CombiaisonPermutation {
  double factorielle(int n){
    double fact = 1;
    for(int i = 1; i <= n; i++){
      fact *= i;
    }
    return fact;
  }

  double combinaison(int n, int k){
    // C(n,k) = n! / (k! × (n-k)!)
    if(k > n || k < 0 || n < 0){
      throw Exception("Impossible");
    }

    double conbine = factorielle(n)/ (factorielle(k) * factorielle(n-k));
    return conbine;
  }
  
  double permutation(int n, int k){
    //P(n,k) = n! / (n-k)!
    if(k > n || k < 0 || n < 0){
      throw Exception("Impossible");
    }
    
    double permute = factorielle(n) / (factorielle(n-k));
    return permute;
  }
  
}

void main(){
  CombiaisonPermutation cp = CombiaisonPermutation();
  print(cp.permutation(5, 5));
  print(cp.combinaison(5, 5));
}