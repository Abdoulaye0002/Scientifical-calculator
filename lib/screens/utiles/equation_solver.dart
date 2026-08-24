import 'dart:math';

class Equation{
 
    double a;
    double b;
    double c;
    Equation(this.a, this.b, this.c);

    List<double> resolver (){
        List<double> variables = [];

        if(a == 0 && b == 0 && c == 0){
            throw Exception("Pas de solution dans R");
        }
        else if(a == 0 && b == 0 && c != 0){
            throw Exception("Impossible");
        }
        else if(a == 0 && b != 0 && c != 0){
            // alors bx + c = 0
            double x = (-1*c)/b;
            variables.add(x);
        }else{
            double discriminant = (pow(b, 2) - 4*a*c);
            if(discriminant == 0){
                // alors il existe une solution #### So, it exist a solution
                double x0 = (-b)/(2*a);
                variables.add(x0);
            }
            else if(discriminant < 0){
                // alors il n'existe pas de solution dans R ## so, it don't exist nothing in R
                throw Exception("Pas de solution dans R");            
            }else{
                // alors il existe deux double solution X1 et X2 dans R
                double x1 = ((-b) - sqrt(discriminant))/(2*a);
                double x2 = ((-b) + sqrt(discriminant))/(2*a);
                variables.addAll([x1, x2]);
            }
        }
        return variables;
    }
}

void main (){
    Equation eq = Equation(0, 2, -4);
    print(eq.resolver());
}