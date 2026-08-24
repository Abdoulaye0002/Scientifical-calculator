import 'package:flutter/material.dart';
import 'package:kingdom/screens/utiles/calculator_engine.dart';
import 'package:kingdom/screens/utiles/statistique.dart';

class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key});

  @override
  State<StatsScreen> createState() => _StatistiquesState();
}

class _StatistiquesState extends State<StatsScreen> {

  CalculatorEngine calculator = CalculatorEngine();
  String resultat = "";
  bool isErreurstate = false;

  TextEditingController? controlleractif;
  List<TextEditingController> textControllers = [TextEditingController()];

  void ajout(){
    setState(() {
      textControllers.add(TextEditingController());
    });
    return;
  }

  void supprime(int index){
    setState(() {
      textControllers.removeAt(index);
    });
    return;
  }

  void calcul(){
    try {
      List<double> nbrs = textControllers.map((c) => double.parse(c.text)).toList();
      Statistique stat = Statistique();
      
      double moy = stat.moyenne(nbrs);
      double med = stat.mediane(nbrs);
      double ecart = stat.ecartType(nbrs);
      
      resultat = "moyenne = ${moy.toStringAsFixed(2)} \nmediane = ${med.toStringAsFixed(2)} \necart-type = ${ecart.toStringAsFixed(2)}";

      isErreurstate = false;
    } catch (e) {
      resultat = e.toString();
      isErreurstate = true;
    }
  }


  List<String> statsbuttons = [
    "7","8", "9", "C",
    "4", "5", "6", "⌫",
    "1", "2", "3", "-",
    "", "0", "", "." 
  ];


  List<Widget> buildbutton(List<String> button){
    return button.map((text){
      
      List<String> chif = ["7","8", "9", "4", "5", "6", "1", "2", "3", "0" ];
      List<String> operateur = ["Ajouté", "-", "Supprimé", "Resoud"];

      Color? buttonColor;
      if(chif.contains(text)){
        buttonColor = const Color.fromARGB(218, 78, 77, 77);
      }
      else if(text == "C" || text == "⌫"){
        buttonColor = Colors.grey;
      }
      else if(text == "Ajouté" || text == "Supprimé" || text == "Resoud"){
        buttonColor = const Color.fromARGB(218, 78, 77, 77);
      }
      else if(text == "-" || text == "."){
        buttonColor = const Color.fromARGB(162, 68, 137, 255);
      }
      else{
        buttonColor = const Color.fromARGB(218, 78, 77, 77);
      }
      
      return Padding(
        padding: const EdgeInsets.only(right: 1.1, left: 1.1, top: 0.2, bottom: 8),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: buttonColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),

        onPressed: (){        
            setState(() {
 
              if(chif.contains(text)){
                if(controlleractif != null){
                  controlleractif!.text += text;
                  }
                }
                else if(text == "C"){
                  if(controlleractif != null){
                    controlleractif!.clear();
                  }
                }
                else if(text == "⌫"){
                  if(controlleractif != null){
                   if(controlleractif!.text.length > 1){
                    controlleractif!.text = controlleractif!.text.substring(0, controlleractif!.text.length-1);
                   }else{
                    controlleractif!.clear();
                   }
                  }
              }

              else if(text == "-" || text == "."){
                if(!controlleractif!.text.contains(text) || controlleractif != null){
                  controlleractif!.text += text;
                }
              }
              
              else if(text == 'Ajouté'){
                ajout();
                controlleractif = textControllers.last;
              }
              else if(text == "Supprimé"){
               if(controlleractif != null && textControllers.length > 1){
                  int index = textControllers.indexOf(controlleractif!);
                  if(index != -1){
                    supprime(index);
                    controlleractif = null;
                 }
                
               }
              }
              else if(text == "Resoud"){
                calcul();
              }
            });
          }, 
          child: Text(text, style: TextStyle(fontSize: operateur.contains(text) ? 20 : 30, color: Colors.white),)),
      );
    }).toList();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 39, 39, 39),
      appBar: AppBar(
        title: Text("Calculator : Statistiques", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, wordSpacing: 2),),
        backgroundColor: const Color.fromARGB(162, 68, 137, 255),
        iconTheme: IconThemeData(color: Colors.white, size: 30),
      ),

      body: Column(
        children: [
              Expanded(
                child: GridView.builder(
                  padding: EdgeInsets.all(1),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    childAspectRatio: 2,
                    mainAxisSpacing: 0.01,
                    crossAxisSpacing: 4,
                    ),
                
                  itemCount: textControllers.length,
                  itemBuilder: (context, index){
                    return 
                          TextField(
                            controller : textControllers[index],
                            readOnly: true,
                            showCursor: true,
                            style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                            onTap: (){
                              setState(() {
                                controlleractif = textControllers[index];
                              });
                            },
                            decoration: InputDecoration(
                              
                              border: OutlineInputBorder(
                                borderSide: BorderSide(color: controlleractif == textControllers[index] ? Colors.red : Colors.black,),
                                borderRadius: BorderRadius.circular(20),
                              )
                            ),
                          );
                          },
                      ),
                  ),
          
          Container(
            
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 20, 20, 20),       
              borderRadius: BorderRadius.circular(10),
            ),
                  padding: EdgeInsets.all(10),
                  alignment: Alignment.centerLeft,
                  child: Text(resultat, style: TextStyle(color: isErreurstate ? Colors.red : Colors.white, fontSize: 20, fontWeight: FontWeight.bold),),
                ),

          SizedBox(height: 10,),
          Row(
              children: buildbutton(["Ajouté", "Supprimé", "Resoud"]),
            ),
          SizedBox(height: 10,),
          Expanded(
            flex: 1,
            child: GridView.count(
              padding: EdgeInsets.all(1),
              mainAxisSpacing: 1.1,
              crossAxisCount: 4,
              childAspectRatio: 1.35,
              children: buildbutton(statsbuttons),
              ),
          )
        ],
      )
    );
  }
}