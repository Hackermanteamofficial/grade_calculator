import 'package:flutter/material.dart';
import 'package:grade_calculator/components/tray_card.dart';
import 'package:grade_calculator/grade.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _subjet = TextEditingController();
  final _credit = TextEditingController();
  final _score = TextEditingController();
  //tray data manager
  List<Grade> scores = [

  ];

  void adding(){
    scores.add(Grade(subjetName: _subjet.text, credits: _credit.text.toString(), score: _score.text.toString()));
  }

  //add tray card
  void addTrayCard(){
    setState(() {
      //scores.add();
    });
  }

  void removeTrayCard(int index){
    setState(() {
      scores.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurpleAccent,
      appBar: AppBar(
        title: Text("Grade Calculator"),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.insert_photo_outlined)),
        ],
      ),
      body:
          //displaying the grade average
          //displaying the trays
          ListView.builder(
            itemCount: scores.length,
            itemBuilder: (context, index){
              return TrayCard(subjectController: _subjet, creditController: _credit, scoreController: _score,);
            },
          ),
      floatingActionButton: FloatingActionButton(onPressed: () {addTrayCard();}, child: Icon(Icons.add),),
    );
  }
}
