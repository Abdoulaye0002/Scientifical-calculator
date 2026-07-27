import "parser.dart";
import "evaluator.dart";

class CalculatorEngine {
  String display = "0";

  List<String> fonctions = ["√", "sin", "cos", "tan", "log", "ln"];
  List<String> constant = ["π"];

  void onButtonPressed(String value){
      if(value == 'C'){
        display = '0';
      }

      else if(value == '='){
        List<String> tokens = tokenize(display);
        Evaluator evaluator = Evaluator();
        List<String> postfix = evaluator.topostfix(tokens);
        double result = evaluator.evaluate(postfix);
        if(result % 1 == 0){
          display = result.toInt().toString();
        }else{
          display = result.toString();
        }
      }
      
      else if(value == '.'){
        List<String> a = display.split(RegExp(r"[(+-×÷^)]"));
        if(!a.last.contains('.')){
          display += '.';
        }
        
      }
      else if(value == "⌫"){
          if(display.length > 1){
            display = display.substring(0, display.length -1);
          }else{
            display = '0';
          }
        }
      
      else if(fonctions.contains(value)){
        if(display == "0"){
          display = "$value(";
        }else {
          (display += "$value(");
        }}

      else if(constant.contains(value)){
        if(display == "0"){
          display = "$value×";
        }else {
          (display += "$value×");
        }
        }
      
      else{
          if(display == '0') display = value;
          else{ display += value;}
          }
    }
  }
