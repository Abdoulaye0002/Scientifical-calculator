import 'package:flutter/material.dart';
import 'package:kingdom/screens/utiles/matrix.dart';

class MatrixScreen extends StatefulWidget {
  const MatrixScreen({super.key});

  @override
  State<MatrixScreen> createState() => _MatrixScreenState();
  
}

class _MatrixScreenState extends State<MatrixScreen> {

  List<String> buttons = ["7","8","9","C","4","5","6","⌫","1","2","3","-","","0","","."];

  int ligneA = 2;
  int colonneA = 2;

  int ligneB = 2;
  int colonneB = 2;
  List<int> dimensions = [1, 2, 3, 4, 5];

  List<List<TextEditingController>> controllersA = [];
  List<List<TextEditingController>> controllersB = [];

  void creerControllersA(){
    for(int i=0; i < ligneA; i++){
      List<TextEditingController> indexlignes = [];
      for(int j = 0; j < colonneA; j++){
        indexlignes.add(TextEditingController());
      }
      controllersA.add(indexlignes);
    }
  }
  void creerControllersB(){
    for(int i=0; i < ligneB; i++){
      List<TextEditingController> indexlignes = [];
      for(int j = 0; j < colonneB; j++){
        indexlignes.add(TextEditingController());
      }
      controllersB.add(indexlignes);
    }
  }

  bool operationNecessitantB() => operationSelectionne != "Determinant";

  @override
  void initState() {
    super.initState();

    creerControllersA();
    if (operationNecessitantB()) {
      creerControllersB();
    }
 }

  Matrix recupererMatrixA(){
    List<List<double>> data = [];
    for(List<TextEditingController> ligneactuel in controllersA){
      List<double> liste = [];
      for(TextEditingController controller in ligneactuel){
        if(controller.text.isEmpty){
          throw Exception("Veuillez remplir tous les champs de la matrice");
        }
        else{
          liste.add(double.parse(controller.text));
        }
      }
      data.add(liste);
    }
    return Matrix(data);
  }

    Matrix recupererMatrixB(){
    List<List<double>> data = [];
    for(List<TextEditingController> ligneactuel in controllersB){
      List<double> liste = [];
      for(TextEditingController controller in ligneactuel){
        if(controller.text.isEmpty){
          throw Exception("Veuillez remplir tous les champs de la matrice");
        }
        else{
          liste.add(double.parse(controller.text));
        }
      }
      data.add(liste);
    }
    return Matrix(data);
  }

  List<String> toutesLesOperations = ["Addition", "Soustraction", "Multiplication", "Determinant"];
  String operationSelectionne = "Addition";

  List<String> operationdiponible (){
    List<String> valides = [];
      if(ligneA == ligneB && colonneA == colonneB){
        valides.add("Addition");
        valides.add("Soustraction");
      }
      if(colonneA == ligneB){
        valides.add("Multiplication");
      }
      if(ligneA == colonneA){
        valides.add("Determinant");
      }
    
    return valides;
  }

  Matrix? resultat;
  double? resultatscalaire;
  String? isErreur;

  void calcul(){
    setState(() {
      isErreur = null;
      resultat = null;
      resultatscalaire = null;

      try{
        Matrix a = recupererMatrixA();
        Matrix? b;

        if(operationNecessitantB()){
          b = recupererMatrixB();
        }
        switch(operationSelectionne){
          case "Addition":
            resultat = a.addition(b!);
            break;

          case "Soustraction":
            resultat = a.soustraction(b!);
            break;

          case "Multiplication":
            resultat = a.multiplication(b!);
            break;
          case "Determinant":
            resultatscalaire = a.determinant();
            break;
        }
      }catch(e){
        isErreur = e.toString();
      }
    });
  }

  List<Widget> buildbutton(List<String> button){
    return button.map((text){
      
      List<String> chif = ["7","8", "9", "4", "5", "6", "1", "2", "3", "0" ];
      List<String> operateur = ["Resoud", "-"];

      Color? buttonColor;
      if(chif.contains(text)){
        buttonColor = const Color.fromARGB(218, 78, 77, 77);
      }
      else if(text == "C" || text == "⌫"){
        buttonColor = Colors.grey;
      }
      else if(text == "-" || text == "." || text == "Resoud"){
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
              else if(text == "Resoud"){
                calcul();
              }
            });
          }, 
          child: Text(text, style: TextStyle(fontSize: operateur.contains(text) ? 20 : 30, color: Colors.white),)),
      );
    }).toList();
  }

  TextEditingController? controlleractif;

  final double tailleCase = 50;

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 39, 39, 39),
      appBar: AppBar(
        title: Text("Calculator : Matrice", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, wordSpacing: 2),),
        backgroundColor: const Color.fromARGB(162, 68, 137, 255),
        iconTheme: IconThemeData(color: Colors.white, size: 30),
      ),
      body: Column(
        children: [
        
          SizedBox(
            height: 6 * tailleCase,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: colonneA * tailleCase,
                      height: ligneA * tailleCase,
                      child: GridView.count(
                        crossAxisCount: colonneA,
                        physics: NeverScrollableScrollPhysics(),
                        children: List.generate(ligneA * colonneA, (index){
                          int lig = index ~/ colonneA;
                          int col = index % colonneA;
                          return TextField(
                            controller: controllersA[lig][col],
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            showCursor: true,
                            readOnly: true,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderSide: BorderSide(color: controlleractif == controllersA[lig][col] ? Colors.red : Colors.grey)
                              )
                            ),
                            onTap: (){ setState(() { controlleractif = controllersA[lig][col]; }); },
                          );
                        }),
                      ),
                    ),
                
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: DropdownButton(
                        style: TextStyle(color: Colors.white),
                        value: operationSelectionne,
                        items: operationdiponible().map((op){
                          return DropdownMenuItem(value: op, child: Text(op));
                        }).toList(),
                        onChanged: (opActuel){ setState(() { operationSelectionne = opActuel!; }); },
                      ),
                    ),
                
                    if(operationNecessitantB())
                      SizedBox(
                        width: colonneB * tailleCase,
                        height: ligneB * tailleCase,
                        child: GridView.count(
                          crossAxisCount: colonneB,
                          physics: NeverScrollableScrollPhysics(),
                          children: List.generate(ligneB * colonneB, (index){
                            int lig = index ~/ colonneB;
                            int col = index % colonneB;
                            return TextField(
                              controller: controllersB[lig][col],
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                              showCursor: true,
                              readOnly: true,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(color: controlleractif == controllersB[lig][col] ? Colors.red : Colors.grey)
                                )
                              ),
                              onTap: (){ setState(() { controlleractif = controllersB[lig][col]; }); },
                            );
                          }),
                        ),
                      ),
                
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: isErreur != null
                        ? Text(isErreur!, style: TextStyle(color: Colors.red))
                        : resultatscalaire != null
                          ? Text("Résultat : ${resultatscalaire!.toStringAsFixed(2)}", style: TextStyle(color: Colors.white))
                          : resultat != null
                            ? SizedBox(
                                width: resultat!.colonnes * tailleCase,
                                height: resultat!.lignes * tailleCase,
                                child: GridView.count(
                                  crossAxisCount: resultat!.colonnes,
                                  physics: NeverScrollableScrollPhysics(),
                                  children: List.generate(resultat!.colonnes * resultat!.lignes, (index){
                                    int lig = index ~/ resultat!.colonnes;
                                    int col = index % resultat!.colonnes;
                                    return Center(child: Text(resultat!.data[lig][col].toStringAsFixed(2), style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)));
                                  }),
                                ),
                              )
                            : SizedBox(),
                    ),
                  ],
                ),
              ),
            ),
          ),

        SizedBox(height: 10,),
        SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                      children: [
                        Text("Lignes B: ", style: TextStyle(color: Colors.white),),
                        DropdownButton<int>(
                          value: ligneB,
                          items: dimensions.map((dimension){
                            return DropdownMenuItem<int>(
                              value: dimension,
                              child: Text(dimension.toString()),
                            );
                          }).toList(), 
                          onChanged: (newvalue){
                            setState(() {
                              ligneB = newvalue!;
                              controllersB.clear();
                              if(!operationdiponible().contains(operationSelectionne) && operationdiponible().isNotEmpty){
                                operationSelectionne = operationdiponible().last;
                              }
                              creerControllersB();
                            });
                          }
                        ),
                        
                        Text("Colonnes B: ", style: TextStyle(color: Colors.white),),
                        DropdownButton(
                          value: colonneB,
                          items: dimensions.map((dimension){
                            return DropdownMenuItem<int>(
                              value: dimension,
                              child: Text(dimension.toString())
                              );
                          }).toList(), 
                          onChanged: (newvalue){
                            setState(() {
                              colonneB = newvalue!;
                              controllersB.clear();
                              if(!operationdiponible().contains(operationSelectionne) && operationdiponible().isNotEmpty){
                                operationSelectionne = operationdiponible().last;
                              }
                              creerControllersB();
                            });
                          }
                        ),
                        
                        Text("Lignes A: ", style: TextStyle(color: Colors.white),),
                        DropdownButton<int>(
                          value: ligneA,
                          items: dimensions.map((dimension){
                            return DropdownMenuItem<int>(
                              value: dimension,
                              child: Text(dimension.toString()),
                            );
                          }).toList(), 
                          onChanged: (newvalue){
                            setState(() {
                              ligneA = newvalue!;
                              controllersA.clear();
                              if(!operationdiponible().contains(operationSelectionne) && operationdiponible().isNotEmpty){
                                operationSelectionne = operationdiponible().last;
                              }
                              creerControllersA();
                            });
                          }
                        ),
                        
                        Text("Colonnes A: ", style: TextStyle(color: Colors.white),),
                        DropdownButton(
                          value: colonneA,
                          items: dimensions.map((dimension){
                            return DropdownMenuItem<int>(
                              value: dimension,
                              child: Text(dimension.toString())
                              );
                          }).toList(), 
                          onChanged: (newvalue){
                            setState(() {
                              colonneA = newvalue!;
                              controllersA.clear();
                              if(!operationdiponible().contains(operationSelectionne) && operationdiponible().isNotEmpty){
                                operationSelectionne = operationdiponible().last;
                              }
                              creerControllersA();
                            });
                          }
                        ),
                      ],
                    ),
            ),
                ),

          Expanded(
            flex: 2,
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(child: buildbutton(["Resoud"]).first)],
                ),
                Expanded(
                  flex: 2,
                  child: GridView.count(
                    padding: EdgeInsets.all(1),
                    mainAxisSpacing: 1.1,
                    crossAxisCount: 4,
                    childAspectRatio: 1.35,
                    children: buildbutton(buttons),
                    ),
                ),
              ],
            ),
          ),
        ],
      )
    );
  }
}