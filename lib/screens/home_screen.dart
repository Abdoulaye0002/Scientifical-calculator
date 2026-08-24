import 'package:flutter/material.dart';
import 'package:kingdom/screens/a_propos.dart';
import 'package:kingdom/screens/matrix_screen.dart';
import 'package:kingdom/screens/notions_screen.dart';
import 'package:kingdom/screens/stats_screen.dart';
import 'package:kingdom/screens/utiles/calculator_engine.dart';
import 'package:kingdom/screens/utiles/combinaison_permutation.dart';
import 'package:kingdom/screens/utiles/equation_solver.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

enum Mode { standard, scientifique }

enum Categorie { trigo, log, fonctions, equations, combinatoire, statsMatrice }

class _HomeState extends State<Home> {
  TextEditingController? controlleractif;

  TextEditingController controllerN = TextEditingController();
  TextEditingController controllerK = TextEditingController();

  TextEditingController controllerA = TextEditingController();
  TextEditingController controllerB = TextEditingController();
  TextEditingController controllerC = TextEditingController();

  CalculatorEngine calculator = CalculatorEngine();

  Equation resoudreEquation = Equation(0, 0, 0);

  CombiaisonPermutation combinatoire = CombiaisonPermutation();

  bool? isconbinatoire;

  List<String> carctereautorize = [
    "0",
    "1",
    "2",
    "3",
    "4",
    "5",
    "6",
    "7",
    "8",
    "9",
    ".",
    "+",
    "-",
  ];

  Mode modeactuel = Mode.scientifique;
  Categorie categorieactuel = Categorie.trigo;

  Map<Categorie, List<String>> buttonsParcategorie = {
    Categorie.trigo: ["sin", "cos", "tan"],
    Categorie.log: ["log", "ln"],
    Categorie.fonctions: ["√", "^", "!", "π"],
    Categorie.equations: [],
    Categorie.combinatoire: [],
    Categorie.statsMatrice: [],
  };

  String formatNbr(double nbr) {
    if (nbr % 1 == 0) {
      return nbr.toInt().toString();
    } else {
      return nbr.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 39, 39, 39),
      appBar: AppBar(
        title: Text(
          "Calculator",
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
            wordSpacing: 2,
          ),
        ),
        backgroundColor: const Color.fromARGB(162, 68, 137, 255),
        iconTheme: IconThemeData(color: Colors.white, size: 30),
      ),

      drawer: Drawer(
        backgroundColor: const Color.fromARGB(162, 68, 137, 255),

        child: ListView(
          children: [
            ListTile(
              title: Text(
                "Standard",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              trailing: Icon(Icons.calculate, color: Colors.white, size: 30),
              onTap: () {
                setState(() {
                  modeactuel = Mode.standard;
                  controlleractif = null;
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text(
                "Scientifique",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              trailing: Icon(Icons.science, color: Colors.white, size: 30),
              onTap: () {
                setState(() {
                  modeactuel = Mode.scientifique;
                  controlleractif = null;
                });
                Navigator.pop(context);
              },
            ),

            ListTile(
              title: Text(
                "Quelquels Notions importants",
                style: TextStyle(color: Colors.white,),
              ),
              trailing: Icon(Icons.school_outlined, color: Colors.white, size: 30),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => NotionsScreen()));
              },
            ),

            ListTile(
              title: Text(
                "A propos",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              trailing: Icon(Icons.info, color: Colors.white, size: 30),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => AboutScreen()));
              },
            ),

            Text("Version : 1.0.0")
          ],
        ),
      ),
      body: GestureDetector(
        onTap: () {
          setState(() {
            controlleractif = null;
            isconbinatoire = null;
          });
        },
        behavior: HitTestBehavior.translucent,
        child: Column(
          children: [
            Expanded(
              child: Container(
                alignment: Alignment.topRight,
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Text(
                      calculator.expressionprecedente.isEmpty
                          ? ""
                          : "${calculator.expressionprecedente} =",
                      style: TextStyle(color: Colors.grey, fontSize: 27),
                    ),
                    SizedBox(height: 10),
                    Text(
                      calculator.display,
                      style: TextStyle(
                        color: calculator.isErreur == true
                            ? Colors.red
                            : Colors.white,
                        fontSize:
                            calculator.isErreur == true ||
                                categorieactuel == Categorie.equations
                            ? 27
                            : 54,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            modeactuel == Mode.scientifique
                ? SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        TextButton(
                          onPressed: () {
                            setState(() {
                              categorieactuel = Categorie.trigo;
                              controlleractif = null;
                            });
                          },
                          child: Text(
                            "Trigo",
                            style: TextStyle(
                              color: categorieactuel == Categorie.trigo
                                  ? Colors.blueAccent
                                  : Colors.white,
                            ),
                          ),
                        ),

                        TextButton(
                          onPressed: () {
                            setState(() {
                              categorieactuel = Categorie.log;
                              controlleractif = null;
                            });
                          },
                          child: Text(
                            "log",
                            style: TextStyle(
                              color: categorieactuel == Categorie.log
                                  ? Colors.blueAccent
                                  : Colors.white,
                            ),
                          ),
                        ),

                        TextButton(
                          onPressed: () {
                            setState(() {
                              categorieactuel = Categorie.equations;
                              controlleractif = null;
                            });
                          },
                          child: Text(
                            "Equations",
                            style: TextStyle(
                              color: categorieactuel == Categorie.equations
                                  ? Colors.blueAccent
                                  : Colors.white,
                            ),
                          ),
                        ),

                        TextButton(
                          onPressed: () {
                            setState(() {
                              categorieactuel = Categorie.fonctions;
                              controlleractif = null;
                            });
                          },
                          child: Text(
                            "Fonctions",
                            style: TextStyle(
                              color: categorieactuel == Categorie.fonctions
                                  ? Colors.blueAccent
                                  : Colors.white,
                            ),
                          ),
                        ),

                        TextButton(
                          onPressed: () {
                            setState(() {
                              categorieactuel = Categorie.combinatoire;
                              controlleractif = null;
                            });
                          },
                          child: Text(
                            "Combinatoire",
                            style: TextStyle(
                              color: categorieactuel == Categorie.combinatoire
                                  ? Colors.blueAccent
                                  : Colors.white,
                            ),
                          ),
                        ),

                        TextButton(
                          onPressed: () {
                            setState(() {
                              categorieactuel = Categorie.statsMatrice;
                              controlleractif = null;
                            });
                          },
                          child: Text("Stats/Matrix", style: TextStyle(
                              color: categorieactuel == Categorie.statsMatrice
                                  ? Colors.blueAccent
                                  : Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : SizedBox.shrink(),

            SizedBox(height: 5),

            modeactuel == Mode.scientifique && categorieactuel == Categorie.statsMatrice 
              ?Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                    onPressed: (){
                      setState(() {
                        Navigator.push(
                          context, 
                          MaterialPageRoute(builder: (context) => StatsScreen())
                        );
                      });
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(80,129,128,131,),
                        shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    child: Text(
                      "Stats",
                      style: const TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                            ),
                      )
                    )
                  ),
                  
                  SizedBox(width: 10,),

                  Expanded(
                    child: ElevatedButton(
                    onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => MatrixScreen()));
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(80,129,128,131,),
                        shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    child: Text(
                      "Matrixes",
                      style: const TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                            ),
                      )
                    )
                  )

                ],
              ) : SizedBox.shrink(),

            SizedBox(height: 5,),

            modeactuel == Mode.scientifique && categorieactuel == Categorie.combinatoire
                ? Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              isconbinatoire = true;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isconbinatoire == true
                                ? Colors.grey
                                : const Color.fromARGB(80, 129, 128, 131),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Text(
                            "nCr",
                            style: const TextStyle(
                              fontSize: 20,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(width: 10),

                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              isconbinatoire = false;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isconbinatoire == false
                                ? Colors.grey
                                : const Color.fromARGB(80, 129, 128, 131),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Text(
                            "nPr",
                            style: const TextStyle(
                              fontSize: 20,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                : SizedBox.shrink(),

            SizedBox(width: 15),

            modeactuel == Mode.scientifique && categorieactuel == Categorie.combinatoire
                ? Row(
                    children: [
                      Text("("),
                      Expanded(
                        child: TextField(
                          onTap: () {
                            setState(() {
                              controlleractif = controllerN;
                            });
                          },
                          style: TextStyle(color: Colors.white),
                          readOnly: true,
                          showCursor: true,
                          controller: controllerN,
                          decoration: InputDecoration(
                            labelText: "n",
                            border: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: controlleractif == controllerN
                                    ? Colors.red
                                    : Colors.black,
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(width: 10),

                      Expanded(
                        child: TextField(
                          onTap: () {
                            setState(() {
                              controlleractif = controllerK;
                            });
                          },
                          readOnly: true,
                          showCursor: true,
                          controller: controllerK,
                          style: TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: "k",
                            border: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: controlleractif == controllerK
                                    ? Colors.red
                                    : Colors.black,
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                      ),
                      Text(")"),

                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              try {
                                if (isconbinatoire == null) {
                                  throw Exception(
                                    "Veuillez choisir un conbinatoire",
                                  );
                                }

                                double n = double.parse(controllerN.text);
                                double k = double.parse(controllerK.text);

                                if (isconbinatoire == true) {
                                  double result = combinatoire.combinaison(
                                    n.toInt(),
                                    k.toInt(),
                                  );
                                  calculator.expressionprecedente =
                                      "nCr($n , $k)";
                                  calculator.display = formatNbr(
                                    result,
                                  ).toString();
                                  calculator.isErreur = false;
                                } else if (isconbinatoire == false) {
                                  double result = combinatoire.permutation(
                                    n.toInt(),
                                    k.toInt(),
                                  );
                                  calculator.expressionprecedente =
                                      "nPr($n , $k)";
                                  calculator.display = formatNbr(
                                    result,
                                  ).toString();
                                  calculator.isErreur = false;
                                }
                              } catch (e) {
                                calculator.isErreur = true;
                                calculator.display = e.toString();
                              }
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(
                              162,
                              68,
                              137,
                              255,
                            ),
                          ),
                          child: Text(
                            "Resoud",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  )
                : SizedBox.shrink(),

            SizedBox(height: 5),

            modeactuel == Mode.scientifique
                ? (categorieactuel == Categorie.equations
                      ? Row(
                          children: [
                            Expanded(
                              child: TextField(
                                style: TextStyle(color: Colors.white),
                                controller: controllerA,
                                readOnly: true,
                                showCursor: true,
                                decoration: InputDecoration(
                                  labelText: "a",
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: controlleractif == controllerA
                                          ? Colors.red
                                          : Colors.black,
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                                onTap: () {
                                  setState(() {
                                    controlleractif = controllerA;
                                  });
                                },
                              ),
                            ),
                            SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                "x²",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                              ),
                            ),

                            Expanded(
                              child: TextField(
                                style: TextStyle(color: Colors.white),
                                controller: controllerB,
                                readOnly: true,
                                showCursor: true,
                                decoration: InputDecoration(
                                  labelText: "b",
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: controlleractif == controllerB
                                          ? Colors.red
                                          : Colors.black,
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                                onTap: () {
                                  setState(() {
                                    controlleractif = controllerB;
                                  });
                                },
                              ),
                            ),
                            SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                "x",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                              ),
                            ),

                            Expanded(
                              child: TextField(
                                style: TextStyle(color: Colors.white),
                                controller: controllerC,
                                readOnly: true,
                                showCursor: true,
                                decoration: InputDecoration(
                                  labelText: "c",
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: controlleractif == controllerC
                                          ? Colors.red
                                          : Colors.black,
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                                onTap: () {
                                  setState(() {
                                    controlleractif = controllerC;
                                  });
                                },
                              ),
                            ),
                            SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                " = 0",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                              ),
                            ),

                            ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  try {
                                    double a = double.parse(controllerA.text);
                                    double b = double.parse(controllerB.text);
                                    double c = double.parse(controllerC.text);

                                    calculator.expressionprecedente =
                                        "${a >= 0 ? formatNbr(a.abs()) : "-${formatNbr(a.abs())}"}x² ${b >= 0 ? "+${formatNbr(b.abs())}" : "-${formatNbr(b.abs())}"}x  ${c >= 0 ? "+${formatNbr(c.abs())}" : "-${formatNbr(c.abs())}"} = 0";

                                    Equation eq = Equation(a, b, c);
                                    List<double> result = eq.resolver();

                                    result.length == 1
                                        ? calculator.display =
                                              "x = ${formatNbr(result[0])}"
                                        : calculator.display =
                                              "x1 = ${formatNbr(result[0])}, x2 = ${formatNbr(result[1])}";

                                    calculator.isErreur = false;
                                  } catch (e) {
                                    calculator.isErreur = true;
                                    calculator.display = e.toString();
                                  }
                                });
                              },

                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color.fromARGB(
                                  162,
                                  68,
                                  137,
                                  255,
                                ),
                              ),
                              child: Text(
                                "Resoud",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        )
                      : Row(
                          children: buildButtons(
                            buttonsParcategorie[categorieactuel] ?? [],
                          ),
                        ))
                : SizedBox.shrink(),

            SizedBox(height: 10),
            Expanded(
              flex: 2,
              child: GridView.count(
                padding: EdgeInsets.all(1),
                mainAxisSpacing: 1.1,
                crossAxisCount: modeactuel == Mode.standard ? 4 : 4,
                childAspectRatio: modeactuel == Mode.standard ? 1.35 : 1.35,
                children: buildButtons(
                  modeactuel == Mode.standard ? basiquebuttons : basiquebuttons,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> buildButtons(List<String> buttons) {
    return buttons.map((text) {
      List<String> operatorsBase = ["+", "-", "×", "÷", "="];
      List<String> specialButtons = ["C", "⌫"];
      List<String> fonctionsScientific = [
        "sin",
        "cos",
        "tan",
        "log",
        "ln",
        "√",
        "π",
        "!",
        "^",
      ];

      Color buttoncolors;
      if (specialButtons.contains(text)) {
        buttoncolors = Colors.grey;
      } else if (operatorsBase.contains(text)) {
        buttoncolors = const Color.fromARGB(162, 68, 137, 255);
      } else if (fonctionsScientific.contains(text)) {
        buttoncolors = const Color.fromARGB(80,129,128,131,); 
      } else {
        buttoncolors = const Color.fromARGB(218, 78, 77, 77); 
      }

      return Padding(
        padding: EdgeInsets.only(right: 1.1, left: 1.1, top: 0.2, bottom: 8),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: buttoncolors,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          onPressed: () => setState(() {
            if (controlleractif != null) {
              if (carctereautorize.contains(text)) {
                controlleractif!.text += text;
              } else if (text == "C") {
                controlleractif!.clear();
              } else if (text == "⌫") {
                if (controlleractif!.text.length > 1) {
                  controlleractif!.text = controlleractif!.text.substring(
                    0,
                    controlleractif!.text.length - 1,
                  );
                } else {
                  controlleractif!.clear();
                }
              }
            } else {
              calculator.onButtonPressed(text);
            }
          }),
          child: Text(
            text,
            style: const TextStyle(fontSize: 30, color: Colors.white),
          ),
        ),
      );
    }).toList();
  }

  List<String> basiquebuttons = [
    "C",
    "⌫",
    ".",
    "÷",
    "7",
    "8",
    "9",
    "×",
    "4",
    "5",
    "6",
    "-",
    "1",
    "2",
    "3",
    "+",
    "0",
    "(",
    ")",
    "=",
  ];

  List<String> scientificbutton = [
    "7",
    "8",
    "9",
    "÷",
    "4",
    "5",
    "6",
    "×",
    "1",
    "2",
    "3",
    "-",
    "0",
    "(",
    ")",
    "+",
    ".",
    "=",
    "C",
    "⌫",
    "^",
    "√",
    "sin",
    "cos",
    "tan",
    "log",
    "ln",
    "π",
    "!",
  ];
}
