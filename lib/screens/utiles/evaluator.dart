import 'dart:math';
import 'parser.dart';

void main(){
  Evaluator evaluator = Evaluator();
  String expression = "200!";

  var expr = evaluator.topostfix(tokenize(expression));
  var resulta = evaluator.evaluate(expr);
  print(expression);
  print(tokenize(expression));
  print(expr);
  print(resulta);
}
class Evaluator{
  Map<String, double> constant = {"π": pi};
  List<String> fonctions = ["√", "sin", "cos", "tan", "log", "ln", "!"];

  int priorite(String op){
    if(op == "-" || op == "+") return 1;
    if(op == "×" || op == "÷") return 2;
    if(op == "^") return 3;
    if(fonctions.contains(op)) return 4; 
    return 0;
  }

  List<String> topostfix(List<String> tokens){
    List<String> output = [];
    List<String> stack = [];


    for(String token in tokens){
      if(double.tryParse(token) != null){
        output.add(token);
      }

      else if(token == "!"){
        if(output.isEmpty) throw Exception("Expression invalide");
        output.add(token);
      }

      else if(constant.containsKey(token)){
        output.add(constant[token].toString());
      }

      else if(fonctions.contains(token)){
        stack.add(token);
      }

      else if(token == '('){
        stack.add(token);
      }
      
      else if(token == ")"){
        while(stack.isNotEmpty && stack.last != '('){
          output.add(stack.removeLast());
        }
        if(stack.isNotEmpty) stack.removeLast();
      }

      else{
        while(stack.isNotEmpty && priorite(stack.last) >= priorite(token)){
          output.add(stack.removeLast());
        }
        stack.add(token);
      }
    }

    while(stack.isNotEmpty){
        output.add(stack.removeLast());
      }
    
    return output;
  }


  double evaluate(List<String> postfixe){
    List<double> stack = [];

    for(String token in postfixe){
      if(double.tryParse(token) != null){
        stack.add(double.parse(token));
      } 

      else if(fonctions.contains(token)){
        if(stack.isEmpty) throw Exception("Expression Invalide");

        double a = stack.removeLast();

        switch(token){
          case "!":
            if (a < 0 || a != a.toInt()) {
              throw Exception("Factorielle invalide");
            }
            final int n = a.toInt();
            double fact = 1;
            for (int i = 1; i <= n; i++) {
              fact *= i;
            }
            stack.add(fact.toDouble());
            break;

          case 'sin': 
            stack.add(sin(a * pi / 180));
            break;
          
          case 'cos':
            stack.add(cos(a * pi/180));
            break;
          
          case 'tan':
            stack.add(tan(a * pi/180));
            break;
          
          case 'log':
            if(a<=0) throw Exception("Log indefini");
            stack.add(log(a) / ln10);
            break;

          case 'ln':
            if(a<=0) throw Exception("ln indefini");
            stack.add(log(a));
            break;

          case '√':
            if(a<0) throw Exception("Racine négatif");
            stack.add(sqrt(a));
            break;
        }
      }
      
      else{
        if (stack.length < 2) {
          throw Exception('Expression invalide');
        }

        double b = stack.removeLast();
        double a = stack.removeLast();

        if(token == '+') stack.add(a + b);
        if(token == '-') stack.add(a - b);
        if(token == '×') stack.add(a * b);
        if(token == '÷') {
          if(b == 0) throw Exception ("Division par 0");
          stack.add(a / b);
        }
        if(token == '^') stack.add(pow(a, b).toDouble());
      }
    }
    if (stack.isEmpty) {
      throw Exception('Expression invalide');
    }

    return stack.last; 
  }
}

