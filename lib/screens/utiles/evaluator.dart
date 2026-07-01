import 'dart:math';


class Evaluator{
  int priorite(String op){
    if(op == "-" || op == "+") return 1;
    if(op == "×" || op == "÷") return 2;
    if(op == "^") return 3;
    return 0;
  }

  List<String> topostfix(List<String> tokens){
    List<String> output = [];
    List<String> stack = [];


    for(String token in tokens){
      if(double.tryParse(token) != null){
        output.add(token);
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
      } else {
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

